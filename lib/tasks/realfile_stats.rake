namespace :realfile do
  desc "Muestra la cantidad de RealFile por Site"
  task count_by_site: :environment do
    puts "\n=== Cantidad de RealFile por Site ===\n\n"
    
    # Consulta SQL eficiente
    sql = <<-SQL
      SELECT 
        Site.id,
        Site.name,
        COUNT(RealFile.id) as file_count
      FROM RealFile
      INNER JOIN Resource ON RealFile.owner_id = Resource.id
      INNER JOIN Site ON Resource.site_id = Site.id
      GROUP BY Site.id, Site.name
      ORDER BY file_count DESC
    SQL
    
    results = ActiveRecord::Base.connection.select_all(sql)
    
    if results.empty?
      puts "No se encontraron RealFiles en ningún Site."
    else
      # Encabezado
      printf "%-5s | %-50s | %-10s\n", "ID", "Nombre del Site", "Cantidad"
      puts "-" * 70
      
      total = 0
      results.each do |row|
        site_id = row["id"]
        site_name = (row["name"] || "(Sin nombre)").to_s[0..49]
        count = row["file_count"].to_i
        
        printf "%-5s | %-50s | %-10s\n", site_id, site_name, count
        total += count
      end
      
      puts "-" * 70
      printf "%-5s | %-50s | %-10s\n", "", "TOTAL", total
      puts "\nTotal de Sites: #{results.count}"
      puts "Total de RealFiles: #{total}\n\n"
    end
  end
  
  desc "Muestra estadísticas detalladas de RealFile por Site"
  task stats_by_site: :environment do
    puts "\n=== Estadísticas de RealFile por Site ===\n\n"
    
    # Usando asociaciones de Rails
    Site.includes(resources: :real_files).each do |site|
      real_file_count = site.resources.sum { |resource| resource.real_files.count }
      
      if real_file_count > 0
        puts "Site ID: #{site.id}"
        puts "Nombre: #{site.name || '(Sin nombre)'}"
        puts "Cantidad de RealFiles: #{real_file_count}"
        puts "-" * 50
      end
    end
    
    # Resumen total
    total_real_files = RealFile.count
    sites_with_files = Site.joins(resources: :real_files).distinct.count
    
    puts "\n=== Resumen ==="
    puts "Total de Sites con RealFiles: #{sites_with_files}"
    puts "Total de RealFiles: #{total_real_files}"
    puts "\n"
  end
end

