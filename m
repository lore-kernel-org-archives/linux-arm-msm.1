Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797552815;
	b=lHB/VCOb7xIb0sWi5wATRs9udHDrje60ROelZLl1e8otGHW/Q4VThlpzVJ6A9vV/b+4+
	 NPai55lXssZPcm1xCiZkAu6wPehx7HnjbppsMsopLnUruFnI7FZ2YDg9hK1Q+kholVUOr
	 lzkjlZYvmFWolm4PbhxkPsHUX3suIBi4F0FSezwczubMJ2qrzxRnT0GUMxpHXsd7exYu3
	 6QRvbekfEk3mmxCgDglXhJZ7BW6HAFWfxZXlaN8MWMpqHisdmm4Y9gAAGN3mggZfHqbcG
	 vNFs8WCKzRJ11vdY4onI1ltF3r73UeJYKR+y1+s7ATh0YgHqNHhbcYQMVUM8HNtzZow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797552815;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=kFqEcG7S8fy5k0HizEEOsbG8Vzs+gguA+Z4N0oWV+W8=;
	b=DykhbztTFAo1MpKN1P5S63B3WAVVV/rfklLj8q7TCOFHa0gxSN1qW8ArGdIyg7/lzBgc
	 ValqgZ2Hj5dOJm6ZGWGCs1z4mg9FGoQVw/Uv7dWtoarSe5EZeVXrHlXutZQw0HyDZxjoS
	 EWuC1VxayjIqIVnSDh+VuAyfxjkSFURX3r5SNSickNUrla+Inkg7yuP+BrEonRiNpdydQ
	 yszp40oFOGO8yA92HZVCN4eudL9jyJaz0oUydchMm6oSklgvAAP8J/Utk2WYOK1IFKPsu
	 9PmR8ymFCD4OFN7O4+XCM8zyVPNwm4V5Wm1GavI0uQIkluNChwv1JXYKg0DPQBdam+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EQc595ug;
	arc=none smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 727A8606A323
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 00:13:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 727A8606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=EQc595ug
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3b01d6c2194so1902391fa.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 16:13:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797552812; x=1798157612; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
         :from:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kFqEcG7S8fy5k0HizEEOsbG8Vzs+gguA+Z4N0oWV+W8=;
        b=EQc595ugPIm6Em9adKXu1fdSMQB/Z9pBqK5SwLeCa1cO3KHyQJ7epv7sz2iVuRX5b+
         1T1oHbfXlo4SBLtEuy6YZewBeX/m8dr7HkReChge9rRO2lTmEjRYZZnuUHZlgifxuCKc
         kjlZ4UUnmlmbpznLHjdm8CLh6WQBN6EZzqlBIpVOE6RUtOSmWNrHvBTtJC91BBC+xhh+
         ZIKYHvcfAG8k3e7bX+dnf0tngHh+hvdQPBkZuPJBdgPyeuj6wiv1l2pEhZwv9IVZTFvS
         wZ+2fVGDV8QDvVcLRxCiIvuJiAU9mRt+cWa0pMbURAhhAKA4f+9g+f2ZSMSETqM8JnvC
         w7+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797552812; x=1798157612;
        h=content-transfer-encoding:content-type:in-reply-to:references:cc:to
         :from:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kFqEcG7S8fy5k0HizEEOsbG8Vzs+gguA+Z4N0oWV+W8=;
        b=uh+LUCV3x5mncLq1oD3EE9E0mqYhXP3MnLx2qRrBPfKns63ZG7jqHeS0/931IHkNgO
         tfGshTPRdj4tW6racJLQx8Ae5gqZAGto+ytc8NGixyqBS8BF5xoWi8wyVwGYwNxmIvAo
         RUrdGtJ5hQgPIm2qmAfPeZSy06atkVYu3H51hzL04y8SNy74CYU39Ifx1MSW8aixdO2s
         wPq2ZZ2tCUodRIj2ohtsnFGqQVgI5DdyJJL9RdXjIlcH72sMKFdbCEWfG2CGG8MwWga8
         ikWO/LomjMSpqz1NWrPHZijzlw4DJLGrl3Lxo0cFRWrwIu4zGP2b+pxO8/vDSONy/3dU
         GGfw==
X-Forwarded-Encrypted: i=1; AL+hErF2qAJNYJbwXsgDRUxlOQxZVibSeVjM/25B4gSl6tra+jjpeAnE7HcsLQ80+beTp+w1YZHtrCfHpniQefGs@vger.kernel.org
X-Gm-Message-State: AB4q+uGuIcWcmxR1pQz3AG1kYJ6LPD0LMLRE+LyBkaFODMIsFIugRYxw
	Bxz4seKExSY4qMQ80X1iWI31J3HP52qIO+lmw3Rzcsu49h+PDSkgINNOst84JzXILpMBfb+cJ+J
	YQDppvIc=
X-Gm-Gg: AZFdTZe71aVL6FFgWG1gwhJuR4JqJDTXmZTb87T60Kc6HeJN/FqgE58svUBFjcguGE/
	fhjjM0yxVOW9SezZV9dCi6nUTy+S6CEUv+YQ9LlQAZGtfmIuV3P5jaVZddXK1zuREEF85PHNOQk
	h0nPg+LlYQjnVJYxnGfMbKm4RHWcTCEvbAS/1wVGdIdOqDHseObvZ8gDJRIh/cN04Xmbj9ngwz8
	HXNOzYm/j8JmPgecbxEjVq25gjsnRI5AO1SpymietgGa109uuo2DmsXJ92OPeCaim+cBB7sVbZ8
	++JFwG0F+TKC1rYmDRIhl7moSO3wCBsWCL1BarkpD7JU9bHA4bTUm6clHFMeW/MUP2PMbJ+o1ED
	YQ7Ox4glfD1RSvpy5UtOpZziQFmelbrV5Spe2Kq60S3d6oseTG0jq01igp+bSYEexYAtXCwNRHi
	EWXFyoU6kIXfJ1qBY9QvuiZjURlJngvQzFlRANbiK4E25RRjpZy6iX7VN6G7t8/6MAVHDWiHWzP
	iSHy5i4A5qsaidNDjjhhwTNMzYEZeR3kNMh9VhK2MuMQM9mrOlg8GCy6gvcySBioLm7oZGiDBcO
	pgMbbjAdeVVQdKX6ciTkDcjkrLxJaAmbot9+ksKMtC5/wBchh+QC6R/84m+8edm++oaVPG8mFmB
	aB5hoYB8TUQyCr/syVxHWTTKYMpkFsZCnkAUvTUrj/EWcTSb2Lg==
X-Received: by 2002:a05:6512:6188:b0:5bf:ce24:38c8 with SMTP id 2adb3069b0e04-5c55aefb743mr1018790e87.4.1797552812575;
        Thu, 17 Dec 2026 16:13:32 -0800 (PST)
Received: from [192.168.1.102] (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c56bdff3c5sm116560e87.34.2026.12.17.16.13.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 16:13:32 -0800 (PST)
Message-ID: <ef7515ce-3b39-4b5d-afed-23e43f7403d4@linaro.org>
Date: Fri, 18 Dec 2026 02:13:23 +0200
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] scsi: ufs: qcom: Keep the PHY powered while the link is
 active
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
To: Manivannan Sadhasivam <mani@kernel.org>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: Bart Van Assche <bvanassche@acm.org>,
 Nitin Rawat <quic_nitirawa@quicinc.com>, Can Guo <quic_cang@quicinc.com>,
 Vinod Koul <vkoul@kernel.org>, linux-arm-msm@vger.kernel.org,
 linux-scsi@vger.kernel.org
References: <20261203104315.1658784-1-vladimir.zapolskiy@linaro.org>
In-Reply-To: <20261203104315.1658784-1-vladimir.zapolskiy@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Mani.

On 12/3/26 12:43, Vladimir Zapolskiy wrote:
> Since commit 77d2fa54a945 ("scsi: ufs: qcom : Refactor phy_power_on/off
> calls"), ufs_qcom_setup_clocks() powers the PHY off whenever the host
> clocks are turned off. With the PM levels that keep the link active
> (rpm_lvl and spm_lvl 0 and 2), ufshcd_suspend() turns the clocks off
> after the W-LUN suspended with the link still active, so the link is
> lost. On SM8650 no request completes after the next resume until the
> host is reset, and every access after a runtime suspend stalls for
> 8 to 11 seconds.
> 
> Power the PHY off and on only when the link is not active, as it is
> already done for the device reference clock.
> 
> Fixes: 77d2fa54a945 ("scsi: ufs: qcom : Refactor phy_power_on/off calls")
> Signed-off-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>

Did you have a chance to review the fix?

I believe it's a critical issue, which impacts practically all Qualcomm
platforms with filesystems on UFS, and the problem is easily reproducible.

> ---
>   drivers/ufs/host/ufs-qcom.c | 20 +++++++++++---------
>   1 file changed, 11 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/ufs/host/ufs-qcom.c b/drivers/ufs/host/ufs-qcom.c
> index 6afb8498b8c2..cdde7a363d64 100644
> --- a/drivers/ufs/host/ufs-qcom.c
> +++ b/drivers/ufs/host/ufs-qcom.c
> @@ -1499,21 +1499,23 @@ static int ufs_qcom_setup_clocks(struct ufs_hba *hba, bool on,
>   			if (!ufs_qcom_is_link_active(hba)) {
>   				/* disable device ref_clk */
>   				ufs_qcom_dev_ref_clk_ctrl(host, false);
> -			}
>   
> -			err = phy_power_off(phy);
> -			if (err) {
> -				dev_err(hba->dev, "phy power off failed, ret=%d\n", err);
> -				return err;
> +				err = phy_power_off(phy);
> +				if (err) {
> +					dev_err(hba->dev, "phy power off failed, ret=%d\n", err);
> +					return err;
> +				}
>   			}
>   		}
>   		break;
>   	case POST_CHANGE:
>   		if (on) {
> -			err = phy_power_on(phy);
> -			if (err) {
> -				dev_err(hba->dev, "phy power on failed, ret = %d\n", err);
> -				return err;
> +			if (!ufs_qcom_is_link_active(hba)) {
> +				err = phy_power_on(phy);
> +				if (err) {
> +					dev_err(hba->dev, "phy power on failed, ret = %d\n", err);
> +					return err;
> +				}
>   			}
>   
>   			/* enable the device ref clock for HS mode*/

-- 
Best wishes,
Vladimir
