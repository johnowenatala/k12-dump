# This file is auto-generated from the database dump.
# Note that this schema.rb definition is the authoritative source for your
# database schema. If you need to create the application database on another
# system, you should be using db:schema:load, not running all the migrations
# from scratch. The latter is a flawed and unsustainable approach (the more migrations
# you'll amass, the slower it'll run and the greater likelihood for issues).
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema.define(version: 0) do

  create_table "AnonymousUser", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.string "emailAddress", limit: 256
    t.string "name", limit: 256
  end

  create_table "Answer", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.bigint "question_id", null: false
    t.float "qualification"
    t.index ["question_id"], name: "FK:Answer-Question"
  end

  create_table "AnswerChoice", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.bigint "question_id"
    t.string "text", limit: 255, null: false
    t.index ["question_id"], name: "FK:AnswerChoice-MultipleChoiceQuestion"
  end

  create_table "Comment", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.datetime "postedDate"
    t.datetime "publishedDate"
    t.text "text", limit: 4294967295
    t.integer "author_id"
    t.bigint "container_forId"
    t.string "container_forType", limit: 255
    t.index ["author_id"], name: "FK9BDE863F4D4C4EBA"
    t.index ["container_forId", "container_forType"], name: "FK9BDE863FF7E498BF"
  end

  create_table "Comments", primary_key: ["forId", "forType"], options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.bigint "forId", null: false
    t.string "forType", limit: 255, null: false
    t.boolean "active", null: false
    t.boolean "showComments", null: false
  end

  create_table "Comments_Comment", id: false, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.bigint "Comments_forId", null: false
    t.string "Comments_forType", limit: 255, null: false
    t.bigint "comments_id", null: false
    t.index ["comments_id"], name: "comments_id", unique: true
    t.index ["comments_id"], name: "FK30571B14DCB54705"
    t.index ["Comments_forId", "Comments_forType"], name: "FK30571B142B2A7665"
  end

  create_table "ContactForm", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.string "description", limit: 255
    t.string "destinationEmail", limit: 255
    t.string "title", limit: 255
    t.index ["id"], name: "FK65D33CE4990B03C9"
  end

  create_table "Content", id: :integer, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.string "name", limit: 50
    t.string "description", limit: 5000, null: false
    t.integer "unit_id", null: false
    t.index ["unit_id"], name: "FK:Content-Unit"
  end

  create_table "DeliveryData", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='InnoDB free: 9216 kB; (`file_id`) REFER `k12bd/EmbeddedFile`'", force: :cascade do |t|
    t.text "observations", limit: 4294967295
    t.bigint "file_id"
    t.integer "user_id"
    t.bigint "anonymousUser_id"
    t.datetime "deliveredAt"
    t.boolean "feedbackSent", null: false
    t.index ["anonymousUser_id"], name: "FK:AnonymousUser-DeliveryData"
    t.index ["file_id"], name: "FK3269B9DE7DE009A6"
    t.index ["user_id"], name: "FK3269B9DEEC935C7A"
  end

  create_table "DocRequest", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.integer "owner_id", null: false
    t.integer "site_id", null: false
    t.bigint "docRequestType_id", null: false
    t.string "documentComment", limit: 1024
    t.datetime "requestDate"
    t.string "requestState", limit: 255, null: false
    t.string "commentToUser", limit: 1024
    t.integer "lastChangedBy_id"
    t.datetime "lastChangeDate"
    t.index ["docRequestType_id"], name: "FK:DocRequest-DocRequestType"
    t.index ["lastChangedBy_id"], name: "FK:User-DocRequest#LastChange"
    t.index ["owner_id"], name: "FK:User-DocRequest#Owner"
    t.index ["site_id"], name: "FK:Site-DocRequest#Site"
  end

  create_table "DocRequestActivation", id: :integer, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.integer "supporter_id", null: false
    t.index ["supporter_id"], name: "FK:DocRequestActivation-Supporter"
  end

  create_table "DocRequestPermission", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.integer "user_id"
    t.integer "site_id"
    t.index ["site_id"], name: "FK:Site-DocRequestPermission"
    t.index ["user_id", "site_id"], name: "OneForUserPerSiteIndex", unique: true
  end

  create_table "DocRequestType", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.integer "supporter_id", null: false
    t.string "name", limit: 255
    t.boolean "active", default: true, null: false
    t.index ["name", "supporter_id"], name: "NoRepeatedDocRequestTypesForSitesIndex", unique: true
    t.index ["supporter_id"], name: "FK:Supporter-DocumentType"
  end

  create_table "Document", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.index ["id"], name: "FK3737353B990B03C9"
  end

  create_table "EmbeddedFile", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.bigint "fileId", null: false
    t.index ["id"], name: "FK6B3F83461E59B873"
  end

  create_table "EmbeddedResource", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.integer "embeddedResourceIndex"
    t.bigint "size", null: false
    t.bigint "embeddedResourceContainer_id"
    t.bigint "resource_id", null: false
    t.integer "site_id", null: false
    t.integer "type_id", null: false
    t.index ["embeddedResourceContainer_id"], name: "FK54B5CD8AC3ADE3A"
    t.index ["resource_id"], name: "FK54B5CD8E2A0819A"
    t.index ["site_id"], name: "FK54B5CD87282DAFA"
    t.index ["type_id"], name: "FK54B5CD885B322F2"
  end

  create_table "EmbeddedResourceContainer", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
  end

  create_table "EmbeddedResourceType", id: :integer, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.string "name", limit: 255
    t.integer "version", null: false
    t.index ["name", "version"], name: "name", unique: true
  end

  create_table "ExtensionHeader", id: :integer, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.string "extension", limit: 255, null: false
    t.string "name", limit: 30, null: false
    t.integer "version", null: false
    t.index ["extension", "name", "version"], name: "extension", unique: true
  end

  create_table "File", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.index ["id"], name: "FK21699C990B03C9"
  end

  create_table "Folder", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.index ["id"], name: "FK7DC2088E990B03C9"
  end

  create_table "FormBox", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.text "instructions", limit: 4294967295, null: false
    t.string "title", limit: 255
    t.boolean "allowAnonymousDeliveries", null: false
    t.bigint "file_id"
    t.index ["file_id"], name: "FK3AD72A477DE009A6"
    t.index ["id"], name: "FK3AD72A47990B03C9"
  end

  create_table "FormBoxData", id: false, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.bigint "formbox_id", null: false
    t.bigint "deliveries_id", null: false
    t.index ["deliveries_id"], name: "deliveries_id", unique: true
    t.index ["deliveries_id"], name: "FK4B3B129161A444C5"
    t.index ["formbox_id"], name: "FK4B3B129127F352BB"
  end

  create_table "GeneratedAsset", id: :integer, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.string "defaultAsset", limit: 255
    t.string "defaultAssetSource", limit: 255
    t.string "path", limit: 255, null: false
    t.index ["path"], name: "path", unique: true
  end

  create_table "GenericProfile", id: :integer, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.integer "type", null: false
  end

  create_table "Grade", id: :integer, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.string "name", limit: 255, null: false
  end

  create_table "Grade_Subject", id: false, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.integer "grades_id", null: false
    t.integer "subjects_id", null: false
    t.index ["grades_id"], name: "FK:Grade_Subject-Grade"
    t.index ["subjects_id"], name: "FK:Grade_Subject-Subject"
  end

  create_table "Group", id: :integer, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.integer "joinPolicy", null: false
    t.string "name", limit: 255, null: false
    t.boolean "system", null: false
    t.integer "site_id"
    t.index ["name", "site_id"], name: "name", unique: true
    t.index ["site_id"], name: "FK41E065F7282DAFA"
  end

  create_table "GroupAccessLevel", primary_key: ["resourcePermission", "group"], options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.bigint "resourcePermission", null: false
    t.integer "accessLevel"
    t.integer "group", null: false
    t.index ["group"], name: "FK6BCF4A1BAD0BE5E"
    t.index ["resourcePermission"], name: "FK6BCF4A15426E77A"
  end

  create_table "GroupOwners", id: false, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.integer "groups_id", null: false
    t.integer "users_id", null: false
    t.index ["groups_id", "users_id"], name: "groups_id", unique: true
    t.index ["groups_id"], name: "FK8A00D35F5C991F45"
    t.index ["users_id"], name: "FK8A00D35FE584351D"
  end

  create_table "Group_User", id: false, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.integer "groups_id", null: false
    t.integer "users_id", null: false
    t.index ["groups_id", "users_id"], name: "groups_id", unique: true
    t.index ["groups_id"], name: "FKC33535CB5C991F45"
    t.index ["users_id"], name: "FKC33535CBE584351D"
  end

  create_table "MainSite", id: :integer, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
  end

  create_table "Menu", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
  end

  create_table "MenuItem", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.boolean "container", null: false
    t.string "externalURL", limit: 255
    t.string "name", limit: 255, null: false
    t.bigint "resourceId"
    t.integer "sortOrder", null: false
  end

  create_table "MenuItem_MenuItem", id: false, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.bigint "MenuItem_id", null: false
    t.bigint "menuItems_id", null: false
    t.index ["menuItems_id"], name: "menuItems_id", unique: true
    t.index ["menuItems_id"], name: "FK3EE2699F8F4E280B"
    t.index ["MenuItem_id"], name: "FK3EE2699FFD2B1B3A"
  end

  create_table "Menu_MenuItem", id: false, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.bigint "Menu_id", null: false
    t.bigint "menuItems_id", null: false
    t.index ["menuItems_id"], name: "menuItems_id", unique: true
    t.index ["Menu_id"], name: "FK4B9287F22DFA03FA"
    t.index ["menuItems_id"], name: "FK4B9287F28F4E280B"
  end

  create_table "Message", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.string "body", limit: 4096
    t.datetime "sentAt"
    t.string "subject", limit: 255, null: false
    t.integer "from_id", null: false
    t.bigint "replyOf_id"
    t.index ["from_id"], name: "FK9C2397E7D1EBB03B"
    t.index ["replyOf_id"], name: "FK9C2397E73FAA2940"
  end

  create_table "MessageBox", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.integer "owner_id", null: false
    t.index ["owner_id"], name: "owner_id", unique: true
    t.index ["owner_id"], name: "FK120B1064587A0C92"
  end

  create_table "MessageBoxInbox", primary_key: ["messagebox", "message"], options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.bigint "messagebox", null: false
    t.boolean "readed"
    t.bigint "message", null: false
    t.index ["message"], name: "FK793BC0829875F96E"
    t.index ["messagebox"], name: "FK793BC0828CFEB48"
  end

  create_table "MessageBoxSentMessage", id: false, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.bigint "messagebox", null: false
    t.bigint "sent_id", null: false
    t.index ["sent_id"], name: "sent_id", unique: true
    t.index ["messagebox"], name: "FKEF82BE4B8CFEB48"
    t.index ["sent_id"], name: "FKEF82BE4BD5955489"
  end

  create_table "MessageDestinataries", id: false, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.bigint "Message_id", null: false
    t.integer "destinataries_id", null: false
    t.index ["destinataries_id"], name: "FK573FFAE594A69119"
    t.index ["Message_id"], name: "FK573FFAE5FAC499BA"
  end

  create_table "MessageDestiny", primary_key: ["message", "destinataries"], options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.bigint "message", null: false
    t.boolean "readed"
    t.integer "destinataries", null: false
    t.index ["destinataries"], name: "FK54301C2B72E81F7"
    t.index ["message"], name: "FK54301C2B9875F96E"
  end

  create_table "MessageFiles", id: false, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.bigint "message_id", null: false
    t.bigint "file_id", null: false
    t.index ["message_id"], name: "FK:Message_MessageFiles"
  end

  create_table "ModerationHistory", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.string "action", limit: 255, null: false
    t.datetime "datetime"
    t.string "message", limit: 255
    t.integer "user_id", null: false
    t.index ["user_id"], name: "FK98DBE06EEC935C7A"
  end

  create_table "ModerationInfo", primary_key: ["entityClass", "objectId", "type"], options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.string "entityClass", limit: 255, null: false
    t.bigint "objectId", null: false
    t.integer "type", null: false
    t.integer "site_id", null: false
    t.index ["site_id"], name: "FK98D887147282DAFA"
  end

  create_table "ModerationInfo_ModerationHistory", primary_key: ["ModerationInfo_entityClass", "ModerationInfo_objectId", "ModerationInfo_type", "historyIndex"], options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.string "ModerationInfo_entityClass", limit: 255, null: false
    t.bigint "ModerationInfo_objectId", null: false
    t.integer "ModerationInfo_type", null: false
    t.bigint "history_id", null: false
    t.integer "historyIndex", null: false
    t.index ["history_id"], name: "history_id", unique: true
    t.index ["history_id"], name: "FK88B3340315E1B694"
    t.index ["ModerationInfo_entityClass", "ModerationInfo_objectId", "ModerationInfo_type"], name: "FK88B33403E8519388"
  end

  create_table "MultipleChoiceAnswer", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.bigint "answerChoice_id"
    t.index ["answerChoice_id"], name: "FK:MultipleChoiceAnswer-AnswerChoice"
  end

  create_table "MultipleChoiceQuestion", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.bigint "correctAnswer_id", null: false
    t.index ["correctAnswer_id"], name: "FK:MultipleChoiceQuestion-AnswerChoice"
  end

  create_table "MultipleChoiceQuizSection", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.integer "alternativesQuantity", null: false
    t.integer "wrongsDiscount"
  end

  create_table "MultipleChoiceQuizSectionResult", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.integer "correctAnswers", null: false
    t.integer "wrongAnswers", null: false
    t.integer "omittedAnswers", null: false
  end

  create_table "MultipleChoiceQuizSection_MultipleChoiceQuestion", primary_key: ["MultipleChoiceQuizSection_id", "sortOrder"], options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.bigint "MultipleChoiceQuizSection_id", null: false
    t.bigint "questions_id", null: false
    t.integer "sortOrder", null: false
    t.index ["questions_id"], name: "FK:Multi-MultipleChoiceQuestion"
  end

  create_table "News", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.string "description", limit: 255
    t.boolean "supportAnonymousComments", null: false
    t.boolean "supportComments", null: false
    t.string "title", limit: 255
    t.index ["id"], name: "FK24FEF3990B03C9"
  end

  create_table "NewsPost", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.datetime "modifiedDate"
    t.boolean "published", null: false
    t.datetime "publishedDate"
    t.string "title", limit: 255, null: false
    t.bigint "content_id", null: false
    t.bigint "moreContent_id"
    t.bigint "newsParent_id", null: false
    t.integer "publishedBy_id", null: false
    t.index ["content_id"], name: "content_id", unique: true
    t.index ["content_id"], name: "FK56FC5A33C09B156B"
    t.index ["moreContent_id"], name: "FK56FC5A33822FEA80"
    t.index ["newsParent_id"], name: "FK56FC5A33278D2109"
    t.index ["publishedBy_id"], name: "FK56FC5A331A2E4340"
  end

  create_table "Notification", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.string "message", limit: 4096, null: false
    t.datetime "sentAt"
    t.integer "from_id", null: false
    t.string "subject", limit: 256
    t.index ["from_id"], name: "FK2D45DD0BD1EBB03B"
  end

  create_table "NotificationContainer", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.bigint "unreadCount"
  end

  create_table "Parent", id: :integer, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
  end

  create_table "PhotoAlbum", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.string "description", limit: 255
    t.boolean "supportAnonymousComments", null: false
    t.boolean "supportComments", null: false
    t.string "title", limit: 255
    t.index ["id"], name: "FK56E63B7D990B03C9"
  end

  create_table "PhotoAlbumImageData", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.text "description", limit: 4294967295
    t.integer "height", null: false
    t.integer "width", null: false
    t.bigint "image_id"
    t.integer "author_id", null: false
    t.datetime "createdAt", null: false
    t.datetime "updatedAt"
    t.boolean "deleted", null: false
    t.index ["image_id"], name: "FK83DB68A87D99D567"
  end

  create_table "PhotoAlbum_EmbeddedFile", primary_key: ["PhotoAlbum_id", "embeddedResourceIndex"], options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.bigint "PhotoAlbum_id", null: false
    t.bigint "images_id", null: false
    t.integer "embeddedResourceIndex", null: false
    t.index ["images_id"], name: "images_id", unique: true
    t.index ["images_id"], name: "FKE37C04C87C8C8B2A"
    t.index ["PhotoAlbum_id"], name: "FKE37C04C8B4B79AFD"
  end

  create_table "PhotoAlbum_PhotoAlbumImageData", id: false, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.bigint "PhotoAlbum_id", null: false
    t.bigint "imagesData_id", null: false
    t.index ["imagesData_id"], name: "imagesData_id", unique: true
    t.index ["imagesData_id"], name: "FKC81490E6BEE24DFD"
    t.index ["PhotoAlbum_id"], name: "FKC81490E6B4B79AFD"
  end

  create_table "Profile", id: :integer, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.integer "userSiteRelationship_id", null: false
    t.index ["userSiteRelationship_id"], name: "FK:Profile-UserSiteRelationship"
  end

  create_table "Question", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.bigint "container_id", null: false
    t.integer "content_id", null: false
    t.string "complexity", limit: 255
    t.boolean "closed", default: false, null: false
    t.integer "author_id", null: false
    t.datetime "createdAt", null: false
    t.datetime "lastModified", null: false
    t.string "plainText", limit: 200, null: false
    t.index ["author_id"], name: "FK:Question-User"
    t.index ["content_id"], name: "FK:Question-Content"
    t.index ["container_id"], name: "FK:Question-SimpleTextEmbeddedResourceContainer"
  end

  create_table "Quiz", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.string "title", limit: 150
    t.string "description", limit: 1000
    t.text "instructions"
    t.boolean "allowAnonymousUsers", default: false, null: false
    t.integer "minutesToComplete"
    t.integer "grade_id"
    t.integer "subject_id"
    t.string "status", limit: 255, null: false
    t.boolean "approved", default: false, null: false
    t.integer "demandLevel"
    t.integer "minimumQualification"
    t.integer "maximumScore"
    t.index ["grade_id"], name: "FK:Quiz-Grade"
    t.index ["subject_id"], name: "FK:Quiz-Subject"
  end

  create_table "QuizSection", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.string "title", limit: 150
    t.text "instructions"
    t.integer "sortOrder", null: false
    t.bigint "quiz_id", null: false
    t.index ["quiz_id"], name: "FK:QuizSection-Quiz"
  end

  create_table "QuizSectionResult", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.bigint "quizSection_id", null: false
    t.index ["quizSection_id"], name: "FK:QuizSectionResult-QuizSection"
  end

  create_table "Quiz_Content", id: false, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.bigint "Quiz_id", null: false
    t.integer "contents_id", null: false
    t.index ["contents_id"], name: "FK:Quiz_Content-Content"
  end

  create_table "RealFile", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.string "contentType", limit: 255, null: false
    t.bigint "owner_id"
    t.string "filename", limit: 255
    t.index ["owner_id"], name: "FKD08F285AFC2C94D5"
  end

  create_table "Registry", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.string "actionExtension", limit: 255, null: false
    t.string "actionName", limit: 255, null: false
    t.string "actionRequiredAccessLevel", limit: 255, null: false
    t.datetime "datetime", null: false
    t.string "relatedObjects", limit: 255, null: false
    t.string "resource", limit: 255, null: false
    t.integer "actionExtensionReference_id"
    t.bigint "resourceReference_id"
    t.integer "site_id", null: false
    t.integer "user_id"
    t.index ["actionName"], name: "INDICE_MANUAL_actionName"
    t.index ["actionExtensionReference_id"], name: "FKDAB6945D99F958E4"
    t.index ["resourceReference_id"], name: "FKDAB6945D9A67004B"
    t.index ["site_id"], name: "FKDAB6945D7282DAFA"
    t.index ["user_id"], name: "FKDAB6945DEC935C7A"
  end

  create_table "Resource", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8 COMMENT='InnoDB free: 8192 kB; (`permission_id`) REFER `k12bd/Resourc'", force: :cascade do |t|
    t.datetime "createdAt", null: false
    t.boolean "dirty", null: false
    t.datetime "lastModified", null: false
    t.string "name", limit: 255, null: false
    t.datetime "publishedDate"
    t.bigint "parent_id"
    t.bigint "permission_id", null: false
    t.integer "site_id", null: false
    t.integer "type_id", null: false
    t.index ["parent_id"], name: "FKEF86282ED184F23D"
    t.index ["permission_id"], name: "permission_id", unique: true
    t.index ["permission_id"], name: "FKEF86282E4E603CA8"
    t.index ["site_id", "name", "parent_id"], name: "site_id", unique: true
    t.index ["site_id"], name: "FKEF86282E7282DAFA"
    t.index ["type_id"], name: "FKEF86282E6582D348"
  end

  create_table "ResourceIndex", id: false, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.bigint "resource_id", default: 0, null: false
    t.bigint "ancestor_id", default: 0, null: false
    t.index ["ancestor_id"], name: "FK68C9FD449A527474"
    t.index ["resource_id"], name: "FK68C9FD44E2A0819A"
  end

  create_table "ResourcePermission", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.integer "everyoneAccess", null: false
    t.integer "usersAccess", null: false
    t.integer "owner_id", null: false
    t.index ["owner_id"], name: "FK9503E89D587A0C92"
  end

  create_table "ResourceTemplate", id: :integer, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.binary "content", limit: 4294967295
    t.datetime "lastModified"
    t.string "name", limit: 255, null: false
    t.integer "generatedAsset_id", null: false
    t.index ["generatedAsset_id"], name: "FK143F4AC8876FB89A"
  end

  create_table "ResourceType", id: :integer, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.string "name", limit: 255
    t.integer "version", null: false
    t.index ["name", "version"], name: "name", unique: true
  end

  create_table "Result", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.bigint "quiz_id", null: false
    t.integer "user_id"
    t.bigint "anonymousUser_id"
    t.datetime "createdAt", null: false
    t.datetime "completedAt"
    t.bigint "seed", null: false
    t.float "score"
    t.float "qualification"
    t.index ["anonymousUser_id"], name: "FK:Result-AnonymousUser"
    t.index ["quiz_id"], name: "FK:Result-Quiz"
    t.index ["user_id"], name: "FK:Result-User"
  end

  create_table "Result_Answer", id: false, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.bigint "result_id", null: false
    t.bigint "answer_id", null: false
    t.index ["answer_id"], name: "FK:Result_Answer-Answer"
  end

  create_table "Result_QuizSectionResult", id: false, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.bigint "result_id", null: false
    t.bigint "quizSectionResult_id", null: false
    t.index ["quizSectionResult_id"], name: "FK:Result_QuizSectionResult-QuizSectionResult"
  end

  create_table "School", id: :integer, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.integer "supporter_id"
    t.index ["supporter_id"], name: "FK:School-Supporter"
  end

  create_table "SchoolEducationTypes", id: false, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.integer "School_id", null: false
    t.integer "element"
    t.index ["School_id"], name: "FK:SchoolEducationTypes-School"
  end

  create_table "SchoolInformation", id: :integer, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.string "code", limit: 7
    t.string "detailType", limit: 255
    t.string "type", limit: 255
    t.integer "site_id"
    t.index ["site_id"], name: "FK554B10F87282DAFA"
  end

  create_table "SimpleTextEmbeddedResourceContainer", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.text "text", limit: 4294967295, null: false
    t.index ["id"], name: "FK9068354A5C891124"
  end

  create_table "Site", id: :integer, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.string "webTrackingCode", limit: 255
    t.string "name", limit: 255, null: false
    t.integer "currentConfiguration_id"
    t.bigint "rootFolder_id"
    t.bigint "trashFolder_id"
    t.index ["currentConfiguration_id"], name: "FK27536752D6CECC"
    t.index ["rootFolder_id"], name: "FK275367425F7557"
    t.index ["trashFolder_id"], name: "FK275367F4943C1"
    t.index ["webTrackingCode"], name: "webTrackingCode", unique: true
  end

  create_table "SiteConfiguration", id: :integer, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.bigint "indexResource_id"
    t.bigint "mainMenu_id", null: false
    t.integer "site_id"
    t.integer "skin_id", null: false
    t.index ["indexResource_id"], name: "FK22A650CFF3560188"
    t.index ["mainMenu_id"], name: "mainMenu_id", unique: true
    t.index ["mainMenu_id"], name: "FK22A650CF9600CC21"
    t.index ["site_id"], name: "FK22A650CF7282DAFA"
    t.index ["skin_id"], name: "FK22A650CF7555A73A"
  end

  create_table "SiteHostname", primary_key: ["Site_id", "siteHostnameIndex"], options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.integer "Site_id", null: false
    t.string "hostname", limit: 255
    t.integer "siteHostnameIndex", null: false
    t.index ["hostname"], name: "hostname", unique: true
    t.index ["Site_id"], name: "FKB2A8BCBA7282DAFA"
  end

  create_table "SiteNotification", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.integer "owner_id", null: false
    t.boolean "publicNotification"
    t.index ["id"], name: "FK9CC04DF2D2BF78A6"
    t.index ["owner_id"], name: "FK9CC04DF25879000E"
  end

  create_table "SiteNotificationContainer", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.integer "owner_id"
    t.index ["id"], name: "FK1EA6AEAF893CDA51"
    t.index ["owner_id"], name: "FK1EA6AEAF5879000E"
  end

  create_table "SiteNotificationContainer_Notification", id: false, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.bigint "SiteNotificationContainer_id", null: false
    t.bigint "sentNotifications_id", null: false
    t.index ["sentNotifications_id"], name: "sentNotifications_id", unique: true
    t.index ["SiteNotificationContainer_id"], name: "FK34A62C9B5213B47A"
    t.index ["sentNotifications_id"], name: "FK34A62C9B686EDEF5"
  end

  create_table "SiteNotificationContainer_receivedNotifications", primary_key: ["SiteNotificationContainer_id", "notification"], options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.bigint "SiteNotificationContainer_id", null: false
    t.boolean "readStatus"
    t.bigint "notification", null: false
    t.index ["notification"], name: "FKA5D2E2F7F639F476"
    t.index ["SiteNotificationContainer_id"], name: "FKA5D2E2F75213B47A"
  end

  create_table "SiteNotification_Site", id: false, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.bigint "SiteNotification_id", null: false
    t.integer "destinataries_id", null: false
    t.index ["destinataries_id"], name: "FK62BEA59494A58495"
    t.index ["SiteNotification_id"], name: "FK62BEA594F538233A"
  end

  create_table "SiteResourceType", primary_key: ["site", "resourceType"], options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.integer "site", null: false
    t.boolean "active"
    t.integer "resourceType", null: false
    t.index ["resourceType"], name: "FK625CD56F81818F50"
    t.index ["site"], name: "FK625CD56FF58D412E"
  end

  create_table "Site_ExtensionHeader", id: false, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.integer "Site_id", null: false
    t.integer "availableExtensions_id", null: false
    t.index ["availableExtensions_id"], name: "FK10A832B4A529BA09"
    t.index ["Site_id"], name: "FK10A832B47282DAFA"
  end

  create_table "Skin", id: :integer, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.datetime "lastModified"
  end

  create_table "SkinCSS", id: :integer, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.text "css", limit: 4294967295, null: false
  end

  create_table "SkinParams", primary_key: ["skin_id", "paramKey"], options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.integer "skin_id", null: false
    t.string "paramValue", limit: 255
    t.string "paramKey", limit: 255, default: "", null: false
    t.index ["skin_id"], name: "FK10C2D5837555A73A"
  end

  create_table "Skin_GeneratedAsset_ResourceTemplate", primary_key: ["skin_id", "generatedAsset_id"], options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.integer "skin_id", null: false
    t.integer "generatedAssets_id", null: false
    t.integer "generatedAsset_id", null: false
    t.index ["generatedAsset_id"], name: "FKCE8071E4876FB89A"
    t.index ["generatedAssets_id"], name: "generatedAssets_id", unique: true
    t.index ["generatedAssets_id"], name: "FKCE8071E46188FBF0"
    t.index ["skin_id"], name: "FKCE8071E47555A73A"
  end

  create_table "Student", id: :integer, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
  end

  create_table "Subject", id: :integer, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.string "name", limit: 255, null: false
  end

  create_table "Supporter", id: :integer, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.string "rut", limit: 13
    t.string "type", limit: 255, null: false
  end

  create_table "Teacher", id: :integer, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.boolean "master"
  end

  create_table "TextEmbeddedResourceContainer", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.text "ERLStringData", limit: 4294967295
    t.text "endTextData", limit: 4294967295, null: false
    t.index ["id"], name: "FKE5CF69DC5C891124"
  end

  create_table "TextEmbeddedResourceContainer_textData", primary_key: ["TextEmbeddedResourceContainer_id", "textDataIndex"], options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.bigint "TextEmbeddedResourceContainer_id", null: false
    t.text "element", limit: 4294967295
    t.integer "textDataIndex", null: false
    t.index ["TextEmbeddedResourceContainer_id"], name: "FKB1F697A445E753A"
  end

  create_table "Unit", id: :integer, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.string "name", limit: 255, null: false
    t.integer "grade_id", null: false
    t.integer "subject_id", null: false
    t.index ["grade_id"], name: "FK:Unit-Grade"
    t.index ["subject_id"], name: "FK:Unit-Subject"
  end

  create_table "User", id: :integer, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.boolean "active", null: false
    t.boolean "modifiable", default: true, null: false
    t.string "displayName", limit: 255
    t.string "email", limit: 255
    t.string "password", limit: 255, null: false
    t.string "username", limit: 255, null: false
    t.string "rut", limit: 255
    t.date "birthday"
    t.string "firstName", limit: 255
    t.string "lastName", limit: 255
    t.string "secondLastName", limit: 255
    t.string "phoneNumber", limit: 20
    t.string "cellNumber", limit: 20
    t.index ["email"], name: "email_unique", unique: true
    t.index ["rut"], name: "rut_unique", unique: true
    t.index ["username"], name: "username_unique", unique: true
  end

  create_table "UserAccessLevel", primary_key: ["resourcePermission", "user"], options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.bigint "resourcePermission", null: false
    t.integer "accessLevel"
    t.integer "user", null: false
    t.index ["resourcePermission"], name: "FKF8176B955426E77A"
    t.index ["user"], name: "FKF8176B95F58F5A36"
  end

  create_table "UserSiteRelationship", id: :integer, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.integer "user_id", null: false
    t.integer "site_id", null: false
    t.integer "type"
    t.index ["site_id"], name: "FK:UserSiteRelationship-Site"
    t.index ["user_id"], name: "FK:UserSiteRelationship-User"
  end

  create_table "Version", primary_key: "name", id: :string, limit: 50, options: "ENGINE=MyISAM DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.string "value", limit: 50, null: false
  end

  create_table "VersionedDocumentData", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.string "title", limit: 255, null: false
    t.bigint "container_id", null: false
    t.index ["container_id"], name: "container_id", unique: true
    t.index ["container_id"], name: "FKFB7AAC5C307DA063"
    t.index ["id"], name: "FKFB7AAC5C907FBC6A"
  end

  create_table "VersionedFileData", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.bigint "fileId", null: false
    t.index ["id"], name: "FKD9ADCBBD907FBC6A"
  end

  create_table "VersionedResourceData", id: :bigint, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.bigint "size", null: false
  end

  create_table "VersionedResourceDataIndex", primary_key: ["resource_id", "version"], options: "ENGINE=InnoDB DEFAULT CHARSET=utf8", force: :cascade do |t|
    t.integer "version", null: false
    t.bigint "resource_id", null: false
    t.bigint "versionedResourceData_id", null: false
    t.index ["versionedResourceData_id"], name: "versionedResourceData_id", unique: true
    t.index ["resource_id"], name: "FK519E9443E2A0819A"
    t.index ["versionedResourceData_id"], name: "FK519E94433CA1B8FA"
  end

  create_table "com_eroi_migrate_migrate4j", primary_key: "project", id: :string, limit: 200, options: "ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_spanish_ci", force: :cascade do |t|
    t.integer "version"
  end

  add_foreign_key "Answer", "Question", column: "question_id", name: "FK:Answer-Question"
  add_foreign_key "AnswerChoice", "MultipleChoiceQuestion", column: "question_id", name: "FK:AnswerChoice-MultipleChoiceQuestion"
  add_foreign_key "Comment", "User", column: "author_id", name: "FK9BDE863F4D4C4EBA"
  add_foreign_key "Comment", "Comments", column: ["container_forId", "container_forType"], primary_key: ["forId", "forType"], name: "FK9BDE863FF7E498BF"
  add_foreign_key "Comments_Comment", "Comment", column: "comments_id", name: "FK30571B14DCB54706", on_delete: :cascade
  add_foreign_key "Comments_Comment", "Comments", column: ["Comments_forId", "Comments_forType"], primary_key: ["forId", "forType"], name: "FK30571B142B2A7665"
  add_foreign_key "ContactForm", "Resource", column: "id", name: "FK65D33CE4990B03C9"
  add_foreign_key "Content", "Unit", column: "unit_id", name: "FK:Content-Unit"
  add_foreign_key "DeliveryData", "AnonymousUser", column: "anonymousUser_id", name: "FK:AnonymousUser-DeliveryData"
  add_foreign_key "DeliveryData", "EmbeddedFile", column: "file_id", name: "FK3269B9DE7DE009A6"
  add_foreign_key "DeliveryData", "User", column: "user_id", name: "FK3269B9DEEC935C7A"
  add_foreign_key "DocRequest", "DocRequestType", column: "docRequestType_id", name: "FK:DocRequest-DocRequestType", on_update: :cascade
  add_foreign_key "DocRequest", "Site", column: "site_id", name: "FK:Site-DocRequest#Site", on_delete: :cascade, on_update: :cascade
  add_foreign_key "DocRequest", "User", column: "lastChangedBy_id", name: "FK:User-DocRequest#LastChange", on_delete: :nullify, on_update: :cascade
  add_foreign_key "DocRequest", "User", column: "owner_id", name: "FK:User-DocRequest#Owner", on_delete: :cascade, on_update: :cascade
  add_foreign_key "DocRequestActivation", "Supporter", column: "supporter_id", name: "FK:DocRequestActivation-Supporter", on_delete: :cascade, on_update: :cascade
  add_foreign_key "DocRequestPermission", "Site", column: "site_id", name: "FK:Site-DocRequestPermission", on_delete: :cascade, on_update: :cascade
  add_foreign_key "DocRequestPermission", "User", column: "user_id", name: "FK:User-DocRequestPermission", on_delete: :cascade, on_update: :cascade
  add_foreign_key "DocRequestType", "Supporter", column: "supporter_id", name: "FK:Supporter-DocumentType"
  add_foreign_key "Document", "Resource", column: "id", name: "FK3737353B990B03C9"
  add_foreign_key "EmbeddedFile", "EmbeddedResource", column: "id", name: "FK6B3F83461E59B873"
  add_foreign_key "EmbeddedResource", "EmbeddedResourceContainer", column: "embeddedResourceContainer_id", name: "FK54B5CD8AC3ADE3A"
  add_foreign_key "EmbeddedResource", "EmbeddedResourceType", column: "type_id", name: "FK54B5CD885B322F2"
  add_foreign_key "EmbeddedResource", "Resource", column: "resource_id", name: "FK54B5CD8E2A0819A"
  add_foreign_key "EmbeddedResource", "Site", column: "site_id", name: "FK54B5CD87282DAFA"
  add_foreign_key "File", "Resource", column: "id", name: "FK21699C990B03C9"
  add_foreign_key "Folder", "Resource", column: "id", name: "FK7DC2088E990B03C9"
  add_foreign_key "FormBox", "EmbeddedFile", column: "file_id", name: "FK3AD72A477DE009A6"
  add_foreign_key "FormBox", "Resource", column: "id", name: "FK3AD72A47990B03C9"
  add_foreign_key "FormBoxData", "DeliveryData", column: "deliveries_id", name: "FK4B3B129161A444C5"
  add_foreign_key "FormBoxData", "FormBox", column: "formbox_id", name: "FK4B3B129127F352BB"
  add_foreign_key "GenericProfile", "Profile", column: "id", name: "FK:GenericProfile-Profile", on_delete: :cascade, on_update: :cascade
  add_foreign_key "Grade_Subject", "Grade", column: "grades_id", name: "FK:Grade_Subject-Grade"
  add_foreign_key "Grade_Subject", "Subject", column: "subjects_id", name: "FK:Grade_Subject-Subject"
  add_foreign_key "Group", "Site", column: "site_id", name: "FK41E065F7282DAFA"
  add_foreign_key "GroupAccessLevel", "Group", column: "group", name: "FK6BCF4A1BAD0BE5E"
  add_foreign_key "GroupAccessLevel", "ResourcePermission", column: "resourcePermission", name: "FK6BCF4A15426E77A"
  add_foreign_key "GroupOwners", "Group", column: "groups_id", name: "FK8A00D35F5C991F45"
  add_foreign_key "GroupOwners", "User", column: "users_id", name: "FK8A00D35FE584351D"
  add_foreign_key "Group_User", "Group", column: "groups_id", name: "FKC33535CB5C991F45"
  add_foreign_key "Group_User", "User", column: "users_id", name: "FKC33535CBE584351D"
  add_foreign_key "MainSite", "Site", column: "id", name: "FK:MainSite-Site", on_delete: :cascade, on_update: :cascade
  add_foreign_key "MenuItem_MenuItem", "MenuItem", column: "MenuItem_id", name: "FK3EE2699FFD2B1B3A"
  add_foreign_key "MenuItem_MenuItem", "MenuItem", column: "menuItems_id", name: "FK3EE2699F8F4E280B"
  add_foreign_key "Menu_MenuItem", "Menu", column: "Menu_id", name: "FK4B9287F22DFA03FA"
  add_foreign_key "Menu_MenuItem", "MenuItem", column: "menuItems_id", name: "FK4B9287F28F4E280B"
  add_foreign_key "Message", "Message", column: "replyOf_id", name: "FK:Message_replyOf-Message", on_delete: :nullify, on_update: :cascade
  add_foreign_key "Message", "User", column: "from_id", name: "FK9C2397E7D1EBB03B"
  add_foreign_key "MessageBox", "User", column: "owner_id", name: "FK120B1064587A0C92"
  add_foreign_key "MessageBoxInbox", "Message", column: "message", name: "FK793BC0829875F96E"
  add_foreign_key "MessageBoxInbox", "MessageBox", column: "messagebox", name: "FK793BC0828CFEB48"
  add_foreign_key "MessageBoxSentMessage", "Message", column: "sent_id", name: "FKEF82BE4BD5955489"
  add_foreign_key "MessageBoxSentMessage", "MessageBox", column: "messagebox", name: "FKEF82BE4B8CFEB48"
  add_foreign_key "MessageDestinataries", "Message", column: "Message_id", name: "FK573FFAE5FAC499BA"
  add_foreign_key "MessageDestinataries", "User", column: "destinataries_id", name: "FK573FFAE594A69119"
  add_foreign_key "MessageDestiny", "Message", column: "message", name: "FK54301C2B9875F96E"
  add_foreign_key "MessageDestiny", "User", column: "destinataries", name: "FK54301C2B72E81F7"
  add_foreign_key "MessageFiles", "Message", column: "message_id", name: "FK:Message_MessageFiles", on_delete: :cascade, on_update: :cascade
  add_foreign_key "ModerationHistory", "User", column: "user_id", name: "FK98DBE06EEC935C7A"
  add_foreign_key "ModerationInfo", "Site", column: "site_id", name: "FK98D887147282DAFA"
  add_foreign_key "ModerationInfo_ModerationHistory", "ModerationHistory", column: "history_id", name: "FK88B3340315E1B694"
  add_foreign_key "ModerationInfo_ModerationHistory", "ModerationInfo", column: ["ModerationInfo_entityClass", "ModerationInfo_objectId", "ModerationInfo_type"], primary_key: ["entityClass", "objectId", "type"], name: "FK88B33403E8519388"
  add_foreign_key "MultipleChoiceAnswer", "Answer", column: "id", name: "FK:MultipleChoiceAnswer-Answer"
  add_foreign_key "MultipleChoiceAnswer", "AnswerChoice", column: "answerChoice_id", name: "FK:MultipleChoiceAnswer-AnswerChoice"
  add_foreign_key "MultipleChoiceQuestion", "AnswerChoice", column: "correctAnswer_id", name: "FK:MultipleChoiceQuestion-AnswerChoice"
  add_foreign_key "MultipleChoiceQuestion", "Question", column: "id", name: "FK:MultipleChoiceQuestion-Question"
  add_foreign_key "MultipleChoiceQuizSection", "QuizSection", column: "id", name: "FK:MultipleChoiceQuizSection-QuizSection"
  add_foreign_key "MultipleChoiceQuizSectionResult", "QuizSectionResult", column: "id", name: "FK:MultipleChoiceQuizSectionResult-QuizSectionResult"
  add_foreign_key "MultipleChoiceQuizSection_MultipleChoiceQuestion", "MultipleChoiceQuestion", column: "questions_id", name: "FK:Multi-MultipleChoiceQuestion"
  add_foreign_key "MultipleChoiceQuizSection_MultipleChoiceQuestion", "MultipleChoiceQuizSection", column: "MultipleChoiceQuizSection_id", name: "FK:Multi-MultipleChoiceQuizSection"
  add_foreign_key "News", "Resource", column: "id", name: "FK24FEF3990B03C9"
  add_foreign_key "NewsPost", "News", column: "newsParent_id", name: "FK56FC5A33278D2109"
  add_foreign_key "NewsPost", "SimpleTextEmbeddedResourceContainer", column: "content_id", name: "FK56FC5A33C09B156B"
  add_foreign_key "NewsPost", "SimpleTextEmbeddedResourceContainer", column: "moreContent_id", name: "FK56FC5A33822FEA80"
  add_foreign_key "NewsPost", "User", column: "publishedBy_id", name: "FK56FC5A331A2E4340"
  add_foreign_key "Notification", "User", column: "from_id", name: "FK2D45DD0BD1EBB03B"
  add_foreign_key "Parent", "Profile", column: "id", name: "FK:Parent-Profile", on_delete: :cascade, on_update: :cascade
  add_foreign_key "PhotoAlbum", "Resource", column: "id", name: "FK56E63B7D990B03C9"
  add_foreign_key "PhotoAlbumImageData", "EmbeddedFile", column: "image_id", name: "FK83DB68A87D99D567"
  add_foreign_key "PhotoAlbum_EmbeddedFile", "EmbeddedFile", column: "images_id", name: "FKE37C04C87C8C8B2A"
  add_foreign_key "PhotoAlbum_EmbeddedFile", "PhotoAlbum", column: "PhotoAlbum_id", name: "FKE37C04C8B4B79AFD"
  add_foreign_key "PhotoAlbum_PhotoAlbumImageData", "PhotoAlbum", column: "PhotoAlbum_id", name: "FKC81490E6B4B79AFD"
  add_foreign_key "PhotoAlbum_PhotoAlbumImageData", "PhotoAlbumImageData", column: "imagesData_id", name: "FKC81490E6BEE24DFD"
  add_foreign_key "Profile", "UserSiteRelationship", column: "userSiteRelationship_id", name: "FK:Profile-UserSiteRelationship", on_delete: :cascade, on_update: :cascade
  add_foreign_key "Question", "Content", column: "content_id", name: "FK:Question-Content"
  add_foreign_key "Question", "SimpleTextEmbeddedResourceContainer", column: "container_id", name: "FK:Question-SimpleTextEmbeddedResourceContainer"
  add_foreign_key "Question", "User", column: "author_id", name: "FK:Question-User"
  add_foreign_key "Quiz", "Grade", column: "grade_id", name: "FK:Quiz-Grade"
  add_foreign_key "Quiz", "Resource", column: "id", name: "FK:Quiz-Resource"
  add_foreign_key "Quiz", "Subject", column: "subject_id", name: "FK:Quiz-Subject"
  add_foreign_key "QuizSection", "Quiz", column: "quiz_id", name: "FK:QuizSection-Quiz"
  add_foreign_key "QuizSectionResult", "QuizSection", column: "quizSection_id", name: "FK:QuizSectionResult-QuizSection"
  add_foreign_key "Quiz_Content", "Content", column: "contents_id", name: "FK:Quiz_Content-Content"
  add_foreign_key "Quiz_Content", "Quiz", column: "Quiz_id", name: "FK:Quiz_Content-Quiz"
  add_foreign_key "RealFile", "Resource", column: "owner_id", name: "FKD08F285AFC2C94D5"
  add_foreign_key "Registry", "ExtensionHeader", column: "actionExtensionReference_id", name: "FKDAB6945D99F958E4"
  add_foreign_key "Registry", "Resource", column: "resourceReference_id", name: "FKDAB6945D9A67004B"
  add_foreign_key "Registry", "Site", column: "site_id", name: "FKDAB6945D7282DAFA"
  add_foreign_key "Registry", "User", column: "user_id", name: "FKDAB6945DEC935C7A"
  add_foreign_key "Resource", "Folder", column: "parent_id", name: "FKEF86282ED184F23D"
  add_foreign_key "Resource", "ResourcePermission", column: "permission_id", name: "FKEF86282E4E603CA8"
  add_foreign_key "Resource", "ResourceType", column: "type_id", name: "FKEF86282E6582D348"
  add_foreign_key "Resource", "Site", column: "site_id", name: "FKEF86282E7282DAFA"
  add_foreign_key "ResourceIndex", "Folder", column: "ancestor_id", name: "FK68C9FD449A527474"
  add_foreign_key "ResourceIndex", "Resource", column: "resource_id", name: "FK68C9FD44E2A0819A"
  add_foreign_key "ResourcePermission", "User", column: "owner_id", name: "FK9503E89D587A0C92"
  add_foreign_key "ResourceTemplate", "GeneratedAsset", column: "generatedAsset_id", name: "FK143F4AC8876FB89A"
  add_foreign_key "Result", "AnonymousUser", column: "anonymousUser_id", name: "FK:Result-AnonymousUser"
  add_foreign_key "Result", "Quiz", column: "quiz_id", name: "FK:Result-Quiz"
  add_foreign_key "Result", "User", column: "user_id", name: "FK:Result-User"
  add_foreign_key "Result_Answer", "Answer", column: "answer_id", name: "FK:Result_Answer-Answer"
  add_foreign_key "Result_Answer", "Result", column: "result_id", name: "FK:Result_Answer-Result"
  add_foreign_key "Result_QuizSectionResult", "QuizSectionResult", column: "quizSectionResult_id", name: "FK:Result_QuizSectionResult-QuizSectionResult"
  add_foreign_key "Result_QuizSectionResult", "Result", column: "result_id", name: "FK:Result_QuizSectionResult-Result"
  add_foreign_key "School", "Site", column: "id", name: "FK:School-Site", on_delete: :cascade, on_update: :cascade
  add_foreign_key "School", "Supporter", column: "supporter_id", name: "FK:School-Supporter"
  add_foreign_key "SchoolEducationTypes", "School", column: "School_id", name: "FK:SchoolEducationTypes-School", on_delete: :cascade, on_update: :cascade
  add_foreign_key "SchoolInformation", "Site", column: "site_id", name: "FK554B10F87282DAFA"
  add_foreign_key "SimpleTextEmbeddedResourceContainer", "EmbeddedResourceContainer", column: "id", name: "FK9068354A5C891124"
  add_foreign_key "Site", "Folder", column: "rootFolder_id", name: "FK275367425F7557"
  add_foreign_key "Site", "Folder", column: "trashFolder_id", name: "FK275367F4943C1"
  add_foreign_key "Site", "SiteConfiguration", column: "currentConfiguration_id", name: "FK27536752D6CECC"
  add_foreign_key "SiteConfiguration", "Menu", column: "mainMenu_id", name: "FK22A650CF9600CC21"
  add_foreign_key "SiteConfiguration", "Resource", column: "indexResource_id", name: "FK22A650CFF3560188"
  add_foreign_key "SiteConfiguration", "Site", column: "site_id", name: "FK22A650CF7282DAFA"
  add_foreign_key "SiteConfiguration", "Skin", column: "skin_id", name: "FK22A650CF7555A73A"
  add_foreign_key "SiteHostname", "Site", column: "Site_id", name: "FKB2A8BCBA7282DAFA"
  add_foreign_key "SiteNotification", "Notification", column: "id", name: "FK9CC04DF2D2BF78A6"
  add_foreign_key "SiteNotification", "Site", column: "owner_id", name: "FK9CC04DF25879000E"
  add_foreign_key "SiteNotificationContainer", "NotificationContainer", column: "id", name: "FK1EA6AEAF893CDA51"
  add_foreign_key "SiteNotificationContainer", "Site", column: "owner_id", name: "FK1EA6AEAF5879000E"
  add_foreign_key "SiteNotificationContainer_Notification", "Notification", column: "sentNotifications_id", name: "FK34A62C9B686EDEF5"
  add_foreign_key "SiteNotificationContainer_Notification", "SiteNotificationContainer", column: "SiteNotificationContainer_id", name: "FK34A62C9B5213B47A"
  add_foreign_key "SiteNotificationContainer_receivedNotifications", "Notification", column: "notification", name: "FKA5D2E2F7F639F476"
  add_foreign_key "SiteNotificationContainer_receivedNotifications", "SiteNotificationContainer", column: "SiteNotificationContainer_id", name: "FKA5D2E2F75213B47A"
  add_foreign_key "SiteNotification_Site", "Site", column: "destinataries_id", name: "FK62BEA59494A58495"
  add_foreign_key "SiteNotification_Site", "SiteNotification", column: "SiteNotification_id", name: "FK62BEA594F538233A"
  add_foreign_key "SiteResourceType", "ResourceType", column: "resourceType", name: "FK625CD56F81818F50"
  add_foreign_key "SiteResourceType", "Site", column: "site", name: "FK625CD56FF58D412E"
  add_foreign_key "Site_ExtensionHeader", "ExtensionHeader", column: "availableExtensions_id", name: "FK10A832B4A529BA09"
  add_foreign_key "Site_ExtensionHeader", "Site", column: "Site_id", name: "FK10A832B47282DAFA"
  add_foreign_key "SkinParams", "Skin", column: "skin_id", name: "FK10C2D5837555A73A"
  add_foreign_key "Skin_GeneratedAsset_ResourceTemplate", "GeneratedAsset", column: "generatedAsset_id", name: "FKCE8071E4876FB89A"
  add_foreign_key "Skin_GeneratedAsset_ResourceTemplate", "ResourceTemplate", column: "generatedAssets_id", name: "FKCE8071E46188FBF0"
  add_foreign_key "Skin_GeneratedAsset_ResourceTemplate", "Skin", column: "skin_id", name: "FKCE8071E47555A73A"
  add_foreign_key "Student", "Profile", column: "id", name: "FK:Student-Profile", on_delete: :cascade, on_update: :cascade
  add_foreign_key "Teacher", "Profile", column: "id", name: "FK:Teacher-Profile", on_delete: :cascade, on_update: :cascade
  add_foreign_key "TextEmbeddedResourceContainer", "EmbeddedResourceContainer", column: "id", name: "FKE5CF69DC5C891124"
  add_foreign_key "TextEmbeddedResourceContainer_textData", "TextEmbeddedResourceContainer", column: "TextEmbeddedResourceContainer_id", name: "FKB1F697A445E753A"
  add_foreign_key "Unit", "Grade", column: "grade_id", name: "FK:Unit-Grade"
  add_foreign_key "Unit", "Subject", column: "subject_id", name: "FK:Unit-Subject"
  add_foreign_key "UserAccessLevel", "ResourcePermission", column: "resourcePermission", name: "FKF8176B955426E77A"
  add_foreign_key "UserAccessLevel", "User", column: "user", name: "FKF8176B95F58F5A36"
  add_foreign_key "UserSiteRelationship", "Site", column: "site_id", name: "FK:UserSiteRelationship-Site"
  add_foreign_key "UserSiteRelationship", "User", column: "user_id", name: "FK:UserSiteRelationship-User"
  add_foreign_key "VersionedDocumentData", "SimpleTextEmbeddedResourceContainer", column: "container_id", name: "FKFB7AAC5C307DA063"
  add_foreign_key "VersionedDocumentData", "VersionedResourceData", column: "id", name: "FKFB7AAC5C907FBC6A"
  add_foreign_key "VersionedFileData", "VersionedResourceData", column: "id", name: "FKD9ADCBBD907FBC6A"
  add_foreign_key "VersionedResourceDataIndex", "Resource", column: "resource_id", name: "FK519E9443E2A0819A"
  add_foreign_key "VersionedResourceDataIndex", "VersionedResourceData", column: "versionedResourceData_id", name: "FK519E94433CA1B8FA"
end

