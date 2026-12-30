// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get verse =>
      '¡Oh, creyentes! Coman de las cosas buenas que les he proveído, y agradezcan a Dios, si es que [verdaderamente] solo a Él adoran';

  @override
  String get verseNum => '[Al-Baqarah: 172]';

  @override
  String get halalFood => 'Halal Food Pro';

  @override
  String get step1 => 'Escanear el código de barras del producto';

  @override
  String get step2 => 'Comprobar el estado del producto';

  @override
  String get step3 => 'Buscar aditivos alimentarios para comprobar su estado';

  @override
  String get isItHalal => '¿Halal?';

  @override
  String get isItMushbooh => '¿Mushbooh?';

  @override
  String get isItHaram => '¿Haram?';

  @override
  String get start => 'Comienza';

  @override
  String get scanBarcode => 'Escanear el código de barras';

  @override
  String get enterBarcode => 'Introduzca el código de barras';

  @override
  String get orElse => 'O introduzca el código de barras manualmente';

  @override
  String get barcodeScanning => 'Escaneado de códigos de barras';

  @override
  String get scanning => 'Escaneando...';

  @override
  String get noResult => 'Ningún resultado';

  @override
  String get sorry => 'Le pedimos disculpas';

  @override
  String get productNotFound => 'No encontramos ningún producto';

  @override
  String get ingredientsNotFound =>
      'El producto no tiene datos sobre los ingredientes';

  @override
  String get reason => 'La razón podría ser:';

  @override
  String get reason1 =>
      '1. Algo ha ido mal al escanear o escribir el código de barras.';

  @override
  String get reason2 =>
      '2. El producto no está disponible en la base de datos.';

  @override
  String get reason3 =>
      '3. Puede haber un problema temporal con el servidor de la base de datos.';

  @override
  String get reason4 =>
      '4. Puede que haya un problema con tu conexión a Internet.';

  @override
  String get tryAgain => 'Inténtalo de nuevo';

  @override
  String get or => 'O';

  @override
  String get takeIngredientsPicture => 'Fotografiar los ingredientes';

  @override
  String get ingredientsImagePreview =>
      'Vista previa de la imagen de los ingredientes';

  @override
  String get ingredientsLang => 'Idioma de los ingredientes:';

  @override
  String get enterProductName => 'Introduzca el nombre del producto...';

  @override
  String get productNameError => 'El nombre del producto no puede estar vacío.';

  @override
  String get cropImage => 'Recorte de imágenes';

  @override
  String get uploadIngredientsImage => 'Cargar la imagen de los ingredientes';

  @override
  String get error => 'Error';

  @override
  String get errorOccurred =>
      'Se ha producido un error al cargar la imagen, inténtelo de nuevo más tarde.';

  @override
  String get confirmIngredients => 'Confirmar ingredientes';

  @override
  String get save => 'Guardar';

  @override
  String get ingredientsTextError => 'Los ingredientes no pueden estar vacíos.';

  @override
  String get searchAdditives => 'Buscar aditivos por número E...';

  @override
  String get additiveNotFound => 'No se ha podido encontrar el aditivo';

  @override
  String get halal => 'Halal';

  @override
  String get mushbooh => 'Mushbooh';

  @override
  String get haram => 'Haram';

  @override
  String get productAdditives => 'Aditivos del producto';

  @override
  String get productIngredients => 'Ingredientes del producto';

  @override
  String get productFetchError =>
      'Algo ha ido mal, por favor inténtelo más tarde.';

  @override
  String get aboutApp => 'Acerca de la aplicación';

  @override
  String get explanation => 'Títulos explicativos';

  @override
  String get howToUse => 'Cómo utilizarlo';

  @override
  String get usagePolicy => 'Política de uso';

  @override
  String get donate => 'Apóyanos';

  @override
  String get thanksForSupporting => 'Gracias por su apoyo';

  @override
  String get donateWithPaypal => 'Donar con Paypal';

  @override
  String get share => 'Compartir «Halal Food Pro» con otros';
}
