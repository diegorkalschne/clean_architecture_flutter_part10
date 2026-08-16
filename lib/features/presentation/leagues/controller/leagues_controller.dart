import '../../../domain/usecases/leagues/get_leagues_usecase.dart';
import '../store/leagues_store.dart';

class LeaguesController {
  LeaguesController(
    this.getLeaguesUsecase,
    this.leaguesStore,
  );

  final GetLeaguesUsecase getLeaguesUsecase;
  final LeaguesStore leaguesStore;

  Future<void> getLeagues() async {
    // Marca o início do carregamento
    leaguesStore.setLoading(value: true);

    // Executa o UseCase
    final leagues = await getLeaguesUsecase.execute();

    leagues.fold(
      (err) {
        // Em caso de erro, marca que houve um erro (altera o estado)
        leaguesStore.setHasError(value: true);
      },
      (leagues) {
        // Em caso de sucesso, atualiza a lista de ligas (altera o estado)
        leaguesStore.setLeagues(leagues);
      },
    );

    // Sinaliza o final do carregamento
    leaguesStore.setLoading(value: false);
  }
}
