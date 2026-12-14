Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797250402;
	b=ZtcFN65N3pOsQ6SWPdxt4pT7obMad+UnzcYtaZSHRc7QJbhtrRHfqVKayD3FG6eE1iFK
	 r58NEslVPktbyA7VNiW3aSAcNJMa0xkQreLwbkWNXSEYrPk00xsr0B0j4Hwzi2s3xIH4T
	 PtGYP4ZwBTtv8nh5f3kxn/bsbSGNkJK1hNOVTzoooqPI5HL9TAnZz7Em9GTcTgIq4Uevi
	 7ojkY73w5w1hMumnudQMrql7pAueKJo+1jUpyTE8dZdPY+J9ZlFEWjetIuRnE4IDLMsSy
	 CLlaUWnkxEujWDewCV00/HdU2ky6IwHEtBRqI05+bwsLUOsTOgtCVEnfhOilzzxrQ0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4FqqYzmCs8eULXp0NoebgVhIA6Dcc9quxG1/VY0mldo=;
	b=LwQs4DO/yqE+/2bNMKF6SRk5jU3f2n2JKtPDnm592JBwxBKHcI342r/Dw/iudcfhQ/jN
	 LYAOvftt/iGWanjivk7HMp6/3eQjzDqGNlyJ/wrzfIEoFOASDAGBp72zECAMMjDms9Tt+
	 BNS53RDx9M7nYCRj26xfqn3UiuM3HdyfrAdUVrVfYZg2zBQpyB0w9dOTTNt9r+eQuDHSY
	 k4VPufcjR9D3oUtN+Zq3v04piN2qHNnYBNNw119apErw3nYcsO0seKadfMWRtQE/9hUr+
	 uSn3hq/EElmcfqrRrlwTq5KQI9xVQmmf20u4z7g7JxmQXo3xUy0N2/q/8cv5AawZKJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kIatYdfE;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C87606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:13:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65C87606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kIatYdfE
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8b2f59de176so2334350b3a.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 04:13:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797250402; x=1797855202; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4FqqYzmCs8eULXp0NoebgVhIA6Dcc9quxG1/VY0mldo=;
        b=kIatYdfExv1WJSpF41VVPRi/MdSnxivoE06VyAfxoOuax7jwiqtCi/ICCiI5d9pCyT
         0iL9iwl2yfuEGnF4+XYno91O29EB7qqolup6++epsWSrKGDcoVMUSyBHBgFwV8hCTxha
         XaPucwZxPj/C8fH907mqyaPoSvW7Vf9YDiUfBpVwdwoAzNesUEUmbW7KEzoRQHLaKHv5
         fP0nkfF/McDgPwQNk7ro+h9/6czHQGJ4qslB8m+ndXvVGEPAKzdPqUbk5KQUjQQ7t9UN
         0G1e9FRAWEinfbFBkER3c6SMpgU06LbAc+cnb5b0T/pRgD3Wz7kbSQxOA2rV+dhXmf1v
         uq5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797250402; x=1797855202;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4FqqYzmCs8eULXp0NoebgVhIA6Dcc9quxG1/VY0mldo=;
        b=vAYHhlbYsOHuTjXcjmSBpPUlGQ3yoCBJTvp+9YmWPPT82hrRj6WZWaersUga/7ONhE
         z8njHuttqqRs8OMQzSJJMRHiM4VucQPpm9ZlvIkAgIdcNX3gZ6vFaU1c2bw0tmGThORe
         tFxUZ0ziOgA3V8OLcG9QkAC2iqWfamKB81W8fgfAeHM6qs89S+5h/unkDZw+1piaMe9A
         WlLfEQK/WwpCrUYetTirn1336h9NtdKMVJJBWrquzfRn3/CJc6ZLu2/Zgv0/LqmPxZLZ
         s/MNZQ8uIGkqRAVui2Gylq3a+1oDmLVdkUMfKEDvGSbSB6lEgqYv5eaxpjaQD6zfs/yt
         9jfg==
X-Forwarded-Encrypted: i=1; AL+hErEom6MaR5wMsPjJLn6K6gjXIaprCOElWOAYS6vTi1FRE99Cc/PvDcu3yjKzLfe9c9esA8+4guGvfWIY6yTZ@vger.kernel.org
X-Gm-Message-State: AB4q+uF8h3gchcfhwDhQ9N6PVVddQpKk2dw1E2W8au355cczJoV73b0Z
	y1yZgcdCP19phizTS72vHfu5WfBWuXh3zd3v9dYXDR8wRHRR4Qk7MOhQ
X-Gm-Gg: AZFdTZcO76nHlSOl2t2Vp6BoaOsnbeoVsfOAR23nkNb3eVWrgQLmeOlIoHX4SDZoUiG
	tT8V6zVTzR4lRfzqP2bPq0fORZY/58vjJBleAEOkmMVUlH1OLNzC+9QaKkCw2ed3X99BkrQbXFs
	cucopMjXTXok2Md//NLEY5xsE7/998HqPS607Y5vY1OvyrYkLg3q0SMhEJRwA9oBWBHP6qwaZth
	O3BUoNqA058Aw0q+N6eOnrnB6tRumWB1bmgfrc6/BwG6dPa1JwURR2Sbrc40sxEZDsUd1WTzYD7
	yg+KldsPf27S8YfixdfljCHlr3cjiyZxvSMr9Vxp21zK0EEO9V3hzZCR7hBIXN/pYWhQHBFR3xh
	IxkTbsxt8twrPLeke/OOWP2AZKut5RuEkviUm/yilFxQp+vZqDFNogZBC1z1GV2b6HRU4/j6+hp
	B9UiDY73LqhPXP47FWNe4vNYKzo0C114EyX1UGFZ4qBy4X2E8zcj/sio1Er39onhZsw/4eQmZN3
	MB6dSezLlgY+CUSXoyvQrmigv73kapJDqfVbcyS7E77QL6WF9FMVhIDgq048i5Y9ggqMn+cAETr
	IahtetQuSDFySUn0xkljVq69DLddxsmxHCDeWW8OnIvurrie0bp8kvbHgDp+
X-Received: by 2002:a17:90b:5610:b0:3b5:a3:442a with SMTP id 98e67ed59e1d1-3b8ea018905mr4952996a91.40.1797250401635;
        Mon, 14 Dec 2026 04:13:21 -0800 (PST)
Received: from X870E-AORUS-MASTER.kkp-group.com ([2400:4053:d960:1a00:3000:3b49:978c:47b8])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8c6ce177esm16594589a91.13.2026.12.14.04.13.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:13:20 -0800 (PST)
From: Shigeaki Asai <asai.6265@gmail.com>
To: kuldeep.singh@oss.qualcomm.com
Cc: andersson@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	konrad.dybcio@oss.qualcomm.com,
	konradybcio@kernel.org,
	krzk+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	neeraj.soni@oss.qualcomm.com,
	robh@kernel.org,
	sophon@radxa.com
Subject: Re: [PATCH v9 1/2] arm64: dts: qcom: kodiak: enable inline crypto engine for SDHC
Date: Mon, 14 Dec 2026 21:13:05 +0900
Message-ID: <20261214121305.3289635-1-asai.6265@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <43b6eb8a-e447-471a-b304-f7052980d619@oss.qualcomm.com>
References: <43b6eb8a-e447-471a-b304-f7052980d619@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On 14-12-2026 15:36, Kuldeep Singh wrote:
> Seems ice driver initially deferred due to qcom_scm isn't available and
> later probed successfully and sdhci-msm try to get ice handle but seems
> unable to get and device reset could be due to noc error in QTEE which
> might be causing this issue. NOC error details are usually captured in
> TZ logs.
>
> https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git/tree/drivers/soc/qcom/ice.c#n569

qcom_scm was probed at 5.08 seconds. I suspect the ICE probe deferral was
due to waiting for the GCC and power domains.
GCC and the RPMh power domains probed at 17.05 s and 16.75 s, just before
ICE succeeded at 17.38 s.
Also, sdhci_msm remained at -517 until the reset occurred.
I don't know how to get the TZ logs, sorry.

> Do we have complete kernel serial logs? Not sure why qcom_scm didn't
> probe on time as it should be quickest to do so.

I have put the full log, re-captured under the same conditions as before,
on GitHub Gist:
https://gist.github.com/ShigeakiAsai/bfc1dc03ddeda4c6c97117c5ce683d43
Most lines appear twice because of keep_bootcon.
The last kernel line is the cpufreq probe at 26.06 s, and the warm reset
follows right after it.

> Also, looking at device environment you shared initially,
> https://lore.kernel.org/all/20261211-dragon-q6a-feat-fixes-v2-0-213d08b9c7df@radxa.com/
>
> Seems only UFS storage is being enabled(in DT) and not MMC and hence,
> UFS-ICE will be applicable. But then i see sdhci-msm probe too whereas
> there's no DT added for MMC in the shared link.
> Can you please clarify more on setup you are working? Does it have both
> the storages? If so, which one is boot media?

sdhc_1 (eMMC) and sdhc_2 (microSD) are enabled in the upstream
qcs6490-radxa-dragon-q6a.dts.
In the DT I am running, ufshc@1d84000 is disabled.
The firmware boots from SPI NOR, and the OS resides on a microSD card
(sdhc_2). Neither an eMMC module nor a UFS module is installed.

> Please note, ICE works for the storage which is selected as boot media
> and not for the secondary storage with QTEE. If UFS is boot media, then
> MMC_CRYPTO should be off.

In this configuration, where neither eMMC nor UFS serves as the boot
medium, just enabling MMC_CRYPTO causes the reset.
If so, is disabling sdhc_ice in the Q6A DT the right fix?

Thanks,
Shigeaki
