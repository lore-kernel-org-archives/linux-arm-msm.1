Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653868;
	b=RyHoAfFWvM8r0ASolyC7liMlGTifsnPstCwvczWE0+2uw5fJXbGbIU5xoOzCz7JC+nEY
	 UdS1XG3CdpgTKRjL+EAwdXKRj3qqEtK7WuoT50yP47PQHJC5XTxbhLKlT8xwYdDLCPpJj
	 7iTeItVbqOEVIGhpW+wXki8XEGMfYFQWa1mMvDWtiNk6983CqUB0hrMnVR8pPw3iKZwT+
	 81xTDQZXr+CIIv2Vu726ISazL1s82Eji0suWA4X0DWcZkUYTUpZDwDkxBKh9Q9SKSrEMP
	 kwue5qUJcbisj8qjQ6/BAxBaE7DuleUnMvQVX6g5+UW216nXOII6NyBip3xaCfz6ZLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653868;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Zqu6GrqFGFsOZXvoBxYT7k55iS8rIz7u3xlMBRbT00I=;
	b=yRUO8TB8hBMoGY8uhcD0WyAidApC71mST7N2X3GyqAgW+rzpJgkTjAWgk6yAIw6VzSy5
	 I7uN2scsTVue9lIN0ELrQHArVVcGs9poL8R6vm9nUftyRO72rdc5WLKeaKzXhRoG9ELAU
	 p7dxkBA6PfNlhRwwl2Z1izjB1lKQgWmazJZ+f38VTfKFxBgt6ON/XC+lGGjpqRIKUM7g/
	 ThO/7lo3P+h81FXgDljm07IZRewdmD2GKqVYysvmMw4B/CBmeY93Gg8cXKrgUi0X8W+CE
	 HSmuLNV38C3ZsGGR5SMDCfbgam4DvtiFnt9mrJB/5YJXT2lF0XsGgWkBtO9W75+X3ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KOUkWt1z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65B43606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 18:04:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KOUkWt1z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAAC51F00934;
	Wed, 30 Dec 2026 18:04:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798653868;
	bh=Zqu6GrqFGFsOZXvoBxYT7k55iS8rIz7u3xlMBRbT00I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KOUkWt1zPct7S3qDE5qdy+vruN8JLGiNxh7+CKkTgF1fP0rBOlqoEO7tD7UyaoJME
	 pkPL5Qb0vSFawKaaL9KvZlydo/WvBvDmJeFDLLze5lkZ2De4KOojVIHN03cmq8SDdf
	 UJXQ1HP/VY6bqbHnDpST3bbSIvkT+SWBYc9r7Kzoa/Q3an/tP5fnXJBcWGEGdvoBV2
	 7vHGRN1jDDZSdSXl3Ekm7IvRydMVpPYbc1NsQFJViUzsyiAEkvuWwx9gsGFwIBMq0z
	 YxdMFJrLTMf63uAFcKQU0Bq3w3XvT3m3QiQ86CwjVOHE552t7tGuy1SkwPa5zuJ9WJ
	 bdKUdCk7bbGrg==
Message-ID: <sashiko-outbox-293166@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC net-next] net: ipa: Halt the channels of the modem
 when it stops
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christopher Griffin" <christophergriffin05@gmail.com>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20261229-ipa-modem-halt-v1-1-e9ce647e61c6@gmail.com>
References: <20261229-ipa-modem-halt-v1-1-e9ce647e61c6@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 18:04:26 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] net: ipa: gsi_modem_channel_halt() lacks gsi->mutex
  serialization
- [Medium] net: ipa: gsi_modem_channel_halt() retries -EAGAIN without
  delay
- [Medium] net: ipa: ipa_endpoint_modem_halt_all() misses unlisted modem
  GSI channels
--

commit b9d761505aadc78beda22ce28f0dec08d107f039
Author: Christopher Griffin <christophergriffin05@gmail.com>

net: ipa: Halt the channels of the modem when it stops

This commit exports gsi_modem_channel_halt() and adds
ipa_endpoint_modem_halt_all() to clear modem head-of-line blocking and halt
modem GSI channels at the end of ipa_modem_crashed().

> diff --git a/drivers/net/ipa/gsi.c b/drivers/net/ipa/gsi.c
> index 624649484d627..6d4852695a081 100644
> --- a/drivers/net/ipa/gsi.c
> +++ b/drivers/net/ipa/gsi.c
> @@ -1822,7 +1822,7 @@ static int gsi_modem_channel_alloc(struct gsi *gsi,=
 u32 channel_id)
>  				   GSI_GENERIC_ALLOCATE_CHANNEL, 0);
>  }
> =20
> -static void gsi_modem_channel_halt(struct gsi *gsi, u32 channel_id)
> +void gsi_modem_channel_halt(struct gsi *gsi, u32 channel_id)
>  {
>  	u32 retries =3D GSI_CHANNEL_MODEM_HALT_RETRIES;
>  	int ret;

[Severity: Medium]
Can exporting gsi_modem_channel_halt() without taking gsi->mutex race with
concurrent GSI commands?

All GSI commands share gsi->completion and gsi->result in gsi_command(), so
every other public GSI command helper holds gsi->mutex.  Previously only
gsi_channel_setup() and gsi_channel_teardown() called this under gsi->mutex,
but ipa_modem_crashed() now calls it unlocked from the SSR notifier:

CPU0                              CPU1
ipa_remove()                      ipa_modem_crashed()
  ipa_teardown()                    ipa_endpoint_modem_halt_all()
    gsi_channel_stop()                gsi_modem_channel_halt()
      mutex_lock(&gsi->mutex)           gsi_generic_command()
      gsi_command()                       gsi_command()
        reinit_completion(...)              reinit_completion(...)  <-- race
        wait_for_completion_timeout()       wait_for_completion_timeout()

Because ipa_remove() runs ipa_teardown() before ipa_deconfig() unregisters
the SSR notifier, concurrent commands can clobber gsi->completion,
CNTXT_GLOB_IRQ_EN, and gsi->result, causing timeouts or failed halts.

Splitting out an unlocked internal helper for gsi_channel_setup() and
gsi_channel_teardown() and taking gsi->mutex in gsi_modem_channel_halt()
would avoid both the race and a self-deadlock.

[Severity: Medium]
Should gsi_modem_channel_halt() sleep between -EAGAIN retries now that it
halts actively running modem channels?

gsi_modem_channel_halt() loops up to GSI_CHANNEL_MODEM_HALT_RETRIES times
with no delay.  When a running channel transiently enters STOP_IN_PROC and
returns -EAGAIN, all 10 retries can be exhausted in microseconds before the
transition completes, leaving the channel running as the modem powers off.

For comparison, gsi_channel_stop_retry() sleeps 3 to 5 ms via usleep_range()
between -EAGAIN attempts, as adjusted in 3d60e15f6ead ("net: ipa: change st=
op
channel retry delay").

[ ... ]

> diff --git a/drivers/net/ipa/ipa_endpoint.c b/drivers/net/ipa/ipa_endpoin=
t.c
> index 0bd9b9fbbf56b..5ec12f637b9f9 100644
> --- a/drivers/net/ipa/ipa_endpoint.c
> +++ b/drivers/net/ipa/ipa_endpoint.c
> @@ -596,6 +596,24 @@ void ipa_endpoint_modem_pause_all(struct ipa *ipa, b=
ool enable)
>  	}
>  }
> =20
> +/* Halt the GSI channels of all modem endpoints; only RX before IPA v4.0=
 */
> +void ipa_endpoint_modem_halt_all(struct ipa *ipa)
> +{
> +	u32 endpoint_id =3D 0;
> +
> +	while (endpoint_id < ipa->endpoint_count) {
> +		struct ipa_endpoint *endpoint =3D &ipa->endpoint[endpoint_id++];
> +
> +		if (endpoint->ee_id !=3D GSI_EE_MODEM)
> +			continue;
> +
> +		if (endpoint->toward_ipa && ipa->version < IPA_VERSION_4_0)
> +			continue;
> +
> +		gsi_modem_channel_halt(&ipa->gsi, endpoint->channel_id);
> +	}
> +}
> +
>  /* Reset all modem endpoints to use the default exception endpoint */
>  int ipa_endpoint_modem_exception_reset_all(struct ipa *ipa)
>  {

[Severity: Medium]
Does iterating ipa->endpoint[] miss modem GSI channels that are omitted from
the static ipa_data tables?

Upstream ipa_data-v*.c tables intentionally list only a subset of modem
endpoints (for example, ipa_data-v4.1.c defines only channels 0 and 3, and
ipa_data-v5.0.c defines only 0, 2, and 7), and enum ipa_endpoint_name has
only 6 modem entries.

Any unlisted modem GSI channels will be left running across modem stop or
crash, which can still trigger a reset on the next modem start.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-ipa-modem-=
halt-v1-1-e9ce647e61c6@gmail.com?part=3D1
