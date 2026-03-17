class EndPoint {
  ////////////////////////////////////////////////////////////////////////
  static String state = '/api/user/state';
  ////////////////////////////////////////////////////////////////////////
  static String city = '/api/user/city';
  static String cityByState = '/api/user/city/by-state';
  ////////////////////////////////////////////////////////////////////////
  static String auth = '/api/user/auth/';
  static String register = '${auth}register';
  static String login = '${auth}login';
  static String logout = '${auth}logout';
  ////////////////////////////////////////////////////////////////////////
  static String office = '/api/user/office';
  static String officeGet = office;
  static String officeSearch = '$office/search?q=';
  static String officeFilter = '$office/filter';
  static String officeDetails = '$office/';
  static String officeMoreFollowed = '$office/more-followed';
  static String officeMap = '$office/locations';
  ////////////////////////////////////////////////////////////////////////
  static String addPropertyPropertyTypes = '$property-types';
  ////////////////////////////////////////////////////////////////////////
  static String addPropertyProAttributes = '$property-attributes/by-type';
  ////////////////////////////////////////////////////////////////////////
  static String property = '/api/user/property';
  static String addProperty = property;
  static String addPropertyWithOffice = '$property/share/';
  static String myProperties = '$property/my';
  static String myPropertyDetails = '$property/my/';
  static String myPropertyDelete = '$property/';
  static String editPropertyUnShare = '$property/un-share/';
  static String editPropertyDeleteImage = '$property/delete-image/';
  static String editPropertyDeleteVideo = '$property/delete-video/';
  static String myPropertyUpdate = '$property/';
  static String propertyByType = '$property/by-type';
  static String propertyByOffice = '$property/by-office';
  static String propertyFilter = '$property/filter';
  static String propertyDetails = '$property/';
  static String propertySimilar = '$property/similar/';
  static String propertiesReels = '$property/reals';
  ////////////////////////////////////////////////////////////////////////
  static String favorite = '/api/user/favorite';
  static String favoriteAdd = '$favorite/add';
  static String favoriteDelete = '$favorite/delete';
  ////////////////////////////////////////////////////////////////////////
  static String follow = '/api/user/follow';
  static String followAdd = '$follow/add';
  static String followDelete = '$follow/delete';
  ////////////////////////////////////////////////////////////////////////
  static String ratingAdd = '/api/user/rating';
  static String ratingDelete = '/api/user/rating';
  static String ratingEdit = '/api/user/rating/update';
  ////////////////////////////////////////////////////////////////////////
  ////////////////////////////////////////////////////////////////////////
  ////////////////////////////////////////////////////////////////////////
}
