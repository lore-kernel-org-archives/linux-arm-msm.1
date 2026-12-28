Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798476288;
	b=sPKvnq6D4cEqnjJ5EabgkfNC3o7gKRrCR64jrouVy+7SouacRqEbhJVZdJW6qBcBRyS5
	 Hewd58ugQzYjZF/XQHVZTeMbu9ZnvxvcHMDfqNCq2bd3jiES7bD22s7Z+pMOUHGWMTHuy
	 2B9meFub6WtgLs7RIfyYzAGuWfTTJ5xY/JwQhyzSb46vNZpuO5+FGMhIbV/OthRQNHfOI
	 C+U+NqgD0PsUaM/hKuh9CqFHFnvMPMzxJpMQNJ+5BFwGJw0PCEwPyIxKgbKcDKB1fOd/N
	 FO95paHeiT5lPFbdzqo/vAMSDp9r3DBSM3wxgyiLBdViNNWPWIjQMhmkWITI8+H9+PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798476288;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zav5LnDmDaQweWCz/o+9q12wlrsjRmALZ7NF25MhdSE=;
	b=naioZTV6fPC4jByejfMSpx62xwwO45ExKYv8jxpWPn35fmu6TgVCzznDI4Ql/ztiZuzV
	 4pUrtvCYEKLvZ/u1crWiqqcAe0YF0/Mqj61cOv4JmmioW7slFB79HZOJebT3eBUNP7SD7
	 Vp6xyrtYrikXcnMtAD7wGvfjhHux/ucgBT9N6GSRWLx/vDSwu001mCV47EjdkJgx9aVgz
	 3SuTCrtwOlWYu4+WMZDHAOxxyLv0wVi4Tvc970bKYK8PfQOusxxe8WTSiF1Hom6M4pZRZ
	 ygVH99XGj7OCmycPGQpevW2WB1d5jSWB29qiUYrOrz6EiKAd7BJPlziTpLKnPl8xijA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZZuqvBhK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ACB0606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 16:44:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZZuqvBhK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 353411F000D9;
	Mon, 28 Dec 2026 16:44:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798476288;
	bh=zav5LnDmDaQweWCz/o+9q12wlrsjRmALZ7NF25MhdSE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZZuqvBhKPGGC7OrvNsFOpK06c2UTJOGlroPtFRBAYTVmwjm7KsiOomvBAER2/Pt6n
	 4Rz+lwi79gXPok8zYv5AXY7m7kfNApy6tqD+rr/tSVMSNfsLwufwuM1UlKph3e/fn/
	 t57dLQuvfYDkvY38FgtT5ba0kISOCCXvRSS1CCXjV/g4soYwQi1U4cziigmXf98Sei
	 JMVyHr/i9/5x0cyaubA1ScLfFZdXCLGK9wWXlW4/KYHt8HT1rt8nhu4mB39uT/0C3g
	 75noApb/1hxtqh8eADVditKPGk0RXev/aE9JtWtqEA72HqyRld59u6tXDX9ziurkiT
	 wId099V6HnqUQ==
Message-ID: <sashiko-outbox-290625@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] wifi: ath11k: don't free HAL SRNG memory when
 crash recovery
Reply-To: sashiko-reviews@lists.linux.dev
To: "River Zhou" <riverzhou2000@163.com>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20261228162657.6682-1-riverzhou2000@163.com>
References: <river-v2-10-wireless-cover-20261228@163.com>
 <20261228162657.6682-1-riverzhou2000@163.com>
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
Date: Mon, 28 Dec 2026 16:44:47 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] wifi: ath11k: missing Fixes tag and undisclosed CRASH_FLUSH
  state change
- [Low] wifi: ath11k: failed crash recovery skips waking WMI and peer
  waitqueues
--

commit 56bd71109aed1ea44409b4dcfd574178fb9da1bb
Author: River Zhou <riverzhou2000@163.com>

> wifi: ath11k: don't free HAL SRNG memory when crash recovery
>
> Signed-off-by: River Zhou <riverzhou2000@163.com>

[Severity: Low]
This fixes a regression where 32be3ca4cf78 ("wifi: ath11k: HAL SRNG:
don't deinitialize and re-initialize again") left err_hal_srng_deinit
calling ath11k_hal_srng_deinit().  Should this include:

  Fixes: 32be3ca4cf78 ("wifi: ath11k: HAL SRNG: don't deinitialize and re-i=
nitialize again")

The commit message body is also empty and does not mention setting
ATH11K_FLAG_CRASH_FLUSH when ath11k_core_qmi_firmware_ready() fails.

> diff --git a/drivers/net/wireless/ath/ath11k/core.c b/drivers/net/wireles=
s/ath/ath11k/core.c
> index 766ae27306f43..b859b26f31114 100644
> --- a/drivers/net/wireless/ath/ath11k/core.c
> +++ b/drivers/net/wireless/ath/ath11k/core.c
> @@ -2349,16 +2349,24 @@ static int ath11k_core_reconfigure_on_crash(struc=
t ath11k_base *ab)
>  	clear_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags);
> =20
>  	ret =3D ath11k_core_qmi_firmware_ready(ab);
> -	if (ret)
> -		goto err_hal_srng_deinit;
> +	if (ret) {
> +		/* The firmware has been stopped and the data path is gone,
> +		 * but mac80211 may still call into the driver (e.g. drv_start
> +		 * from the wiphy resume). Treat the device as crashed so that
> +		 * WMI, CE and DP TX bail out until a later recovery succeeds.
> +		 *
> +		 * Do not free the HAL SRNG memory here: it is allocated at
> +		 * probe and freed at remove, and rings that were already set
> +		 * up again (e.g. by ath11k_ce_init_pipes()) still point into
> +		 * it.
> +		 */
> +		set_bit(ATH11K_FLAG_CRASH_FLUSH, &ab->dev_flags);
> +		return ret;
> +	}

[Severity: Low]
Should this error path also wake waiters on ab->wmi_ab.tx_credits_wq,
wmi->tx_ce_desc_wq, and ab->peer_mapping_wq after setting
ATH11K_FLAG_CRASH_FLUSH?

Because ATH11K_FLAG_CRASH_FLUSH is cleared before
ath11k_core_qmi_firmware_ready(), a concurrent caller can enter
wait_event_timeout() before the failure path sets it again:

CPU0                                     CPU1
ath11k_core_reconfigure_on_crash()
  clear_bit(ATH11K_FLAG_CRASH_FLUSH, ..)
  ath11k_core_qmi_firmware_ready()
                                         ath11k_wmi_cmd_send()
                                           wait_event_timeout(...)
  set_bit(ATH11K_FLAG_CRASH_FLUSH, ..)
  return ret
                                         <-- stalls until 3s timeout

Without wake_up_all() on those waitqueues (as
ath11k_core_pre_reconfigure_recovery() does for tx_credits_wq and
peer_mapping_wq), any sleeping waiter stalls until its 3-second timeout
expires instead of bailing out promptly.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/river-v2-10-wireles=
s-cover-20261228@163.com?part=3D1
