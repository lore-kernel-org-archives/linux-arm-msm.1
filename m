Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796146488;
	b=1iua9iPtYDTunkG5uv8M9jMcX92xpBJrR3Wu7jhWKMk7gZTQkF7sUBCTUYBR108Wz0YZ
	 IWm8Usd/hG7sWNpokSaJj0vBsc6VWLaQiMOPxnWJH1K2hkX2AVQo22pYyzKKF0sGP2wmj
	 ohJTFuGR7o5S2BfqRNQkYaalL6EFQquFNHyQoJsSnkda4F/sNJp5G/zxYZmYdtX70UDrU
	 OPx34xZ2Y2HMuMINqR71lHCUll6Wh4TAdum7B25HttfpkSQ0qxDZYBotY8q5+XtTxoz36
	 k3CIsLnlVgIvuCnVrlghySBg+JIrGCtaCX1slAUgn8BgZ3UTVeZLWgEzGHshOGmjdtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146488;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SH6CKp/eYsQsmxhs6fcVqOtDwR8RlZsN+uD3PWxM+MI=;
	b=DrxuC7S7xxiA0r1fCA/1Zz4dm6HcVFYTt61k0zmeVPD8E1Ixk3fTv/GFHKotFFHnMcFE
	 1sLOlNthU0bf0NtWSUiWk/Uw0L4Ckf2zJB48Wl+5J3T3Xp9B40G1nPNoqvXPweiQ8khNH
	 NI0Onw9ueXFYMuBf1ud7jqscbzdPjzz6KN/JvVXkRWDdhaYMdzScnxKHHNz8S9GwOKS4M
	 pa5WRyHN3JoAWVF5tAkyiSWmVRJUBvvpLopslkNX8oRWCeB0CKpoNHbDeKMyQJaiGKGIK
	 uCjZ09E7CVbgUPC+67/tM8a3ELnUOxzOYP9lcLqdEmimbZVRFp5aQ4XphwKNeahVK1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fy7oMjzV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c7Hbm0j+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9F8E606A325
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 17:34:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9F8E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fy7oMjzV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c7Hbm0j+
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7cUU284068
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 17:34:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SH6CKp/eYsQsmxhs6fcVqOtDwR8RlZsN+uD3PWxM+MI=; b=Fy7oMjzV/nQbFkOc
	DJfOOtsEalEEq09mBwhhGa6gbFiy1xGEjuejUrDS6fkqjZplsosgQy3RLhNeKiun
	mRljfbtaPzq2ICjfTVI5RU0aOpZdSpxO9it9L8102M/kwFSPs2kp7Zea4AdAjURa
	5GvSNffnMs0mgmEmRanT+o4Kr5c1EMNRbrh7hKkeeF8gi3X3qyz3OQR/ME4HQs/h
	F6bLKq/D/ln3XoAK3YVfI65FYm4/7EPuqtO54yyQAGZbEvir7BbdF5eerAmn4yB3
	Z9u+Jz0B7sjjjneBEV/m0kbiOK9qeuyAOm+yaY5OeHP2XIeXU+y5VUQy3TrNVCcp
	86by5A==
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com [74.125.224.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng2edq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 17:34:46 +0000 (GMT)
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-67dcb5f084cso21889836d50.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 09:34:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796146486; x=1796751286; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SH6CKp/eYsQsmxhs6fcVqOtDwR8RlZsN+uD3PWxM+MI=;
        b=c7Hbm0j+opvbSvGXOjPhyi6VWpGdxZcc3hj2iAzcrCG23E8ckrxEdyiWX4fYusSW6L
         JWqz4w3qg7A2BnAMK7MAHvoT/kKKOMp+YpmhL52NYXDoLIw768nZnY9or8S/dqi7eCY1
         C4vO0b0u0Xtsh1XoEkqgokBthIAHA1oPGPj+t9qkusnfBdi6kif6Sd6YmTbxgDpcYBvE
         E9OhmKn/zMFI/HTWZY2QhEkoIFjZ1GKM0pHDITwY0B2ybVZSZiAIgntARLiHtkjaelI2
         tY/CxMl2aBWKYXHxCEkTENr/OFatHXNyUaGntfxAu3NDP+Hf9B7S4XjuLaZU0SVccJ10
         cgHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796146486; x=1796751286;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SH6CKp/eYsQsmxhs6fcVqOtDwR8RlZsN+uD3PWxM+MI=;
        b=ocW0lym1U7u8RndXa+1SAT6X1/hbCV3A2C3azITy6EDsxGye26x8H5v/xoFyqvRKPN
         +mTlmWSrdy8rw8s4OsIGBmH3XMXU60xtCws/01q3fJSwn8Ia+Ujunxooa2f/+DZ2PiNg
         2NXoxAxQduRW+tZKxvsCsOIghagD6L6aqBVhirKYfGaTpgG36mmIsMbz9lVLDudkkTIu
         aQnKNvBFie1ZxKTDx7MWKOiumbKYGniMhgbzrowiBziZIJTUPk4BYMthukqkjJ9C6Ddl
         jfOVx1iHZY3f5mVDBIhQUsBlwK4tuWi5Kdp46Jtl9KP+8AavP4syEWLNu95FYEzRFC2L
         33KQ==
X-Forwarded-Encrypted: i=1; AL+hErFtBUpwHBA/gB/NgXyH0HFsfajJMfwQ3YpG3vUtnp/dPyyh8J+FYiOE5kRCwQugJLAWXIpjZF0Bm+VHv6pw@vger.kernel.org
X-Gm-Message-State: APuU4Z+K6xUMBaDhMi7EV45ARLB98sOth+NyPRdw/yMULC139A4ruQxk
	KJZrsYlFFuw2Jqen87+YormGECf85PSRPE4nxOePEkSmEvYNUWLgsOfDvPGm6QrGHwODx1aovOZ
	qT//TQW/Q14jye3QckARnWq42vC5P60NJ2MF2VKaOf0bmPFnUDb7Anukad9Bq9sbwz2tn
X-Gm-Gg: AZFdTZd/AXfzaQVMbkpi1IWM1J8zDTUttzt/P/Oec9BC+i2ZzNyIodrF+1bbuzWwrYa
	BKL+KVCZs/ageD+6PEIU2PfpBqWVudKJZ3p6w24kTC9m8r16hk8PA56ZozUKJoFOEHDbXB/T8S/
	6o2fu1NHR71yFKV64F/VN+7try2yY9otCvK5XA8eGkma2A1o+KCcTA3qWflgMet+Cm5+Fwq9juT
	/W5hhU9JQbtWWLe/4xqTiJiB+WM5VrF2t4WX04Gl9W8Xoei71OWMTpHpt9TSwufeKbuaWfDeNEn
	v530OvICqiD/VbJ0H+GDWD1aohYNu8dD/h1FnM+Yw9NZFMVv6lBIyd7Y51UhuNaDWd3rJVJFNhc
	TGwwGmnuj6GM+owmwYrjIicngnbXkdrbKS110z9eMj091f/KWmVzLL1CPu8sRihR16yIOeWfVNY
	QR
X-Received: by 2002:a05:690e:4806:b0:67d:a01b:c243 with SMTP id 956f58d0204a3-67df43f35ddmr8096575d50.23.1796146485439;
        Tue, 01 Dec 2026 09:34:45 -0800 (PST)
X-Received: by 2002:a05:690e:4806:b0:67d:a01b:c243 with SMTP id 956f58d0204a3-67df43f35ddmr8096561d50.23.1796146484789;
        Tue, 01 Dec 2026 09:34:44 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab6bb989eesm71720006f8f.50.2026.12.01.09.34.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 09:34:44 -0800 (PST)
Message-ID: <52d7d6ab-bb67-48b3-ae13-8805f7ad7442@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 17:34:43 +0000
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
Subject: Re: [PATCH v2 0/3] ASoC: qcom: qdsp6: Fix audio after an ADSP restart
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Mohit Sharma <mohit.sharma@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261130075333.43354-1-shengchao.guo@oss.qualcomm.com>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261130075333.43354-1-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 0mddxsqAuupoImlo8wKbDGTXIX10hIOn
X-Proofpoint-GUID: 0mddxsqAuupoImlo8wKbDGTXIX10hIOn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX/0OTEqgSWbF/
 bQ4O1PYZb4o1008fk3QO1BZ8m+QGPg2tE75BGSzZyvzUmutVzzl0NaMmBAFcqrT5DP+sb2kMKTH
 L49ST6kAEBv9RXj5QETqog/oGf0LkKd1tSNnEjMm1scFMbyZSYRdneFmJjr6htMPf/TGwzA2pl3
 634AOd8khoqdDvZ+AV4dUvBDm1NYRwaYJzR3IVI4UyA9CpqcPTrTo0XuXKt6b2I9PbJVuNadiVK
 XqacsT0m68vnXG26YojYOTX0GHKSIaT/EWCFly7Lmpb7g1lwI09vQ2suifeuPYDqFEU4h1/uREC
 EkkbKlZHtcQW1XxN6BLfHzOPFtIcTkg+NIz8fbrCioVkO2FidoZKYROJYSSC9endax5Hu2JbeyO
 ToKcXfYyCG0pZvLSlJFU8MEGBiFyoS66UIhoyBKYZNTW9lNaVd7bYAiVJkRgb2DvnGSFNj/dfAQ
 2YHfVowJVHP7OW6LJmQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfXz/EOe3GIs1uN
 +anfPro5i1cBMwqgbK/QeY1kFJsmXM49YEwntcyH8MGkFAC/I++kGFd8NB+VKMvZ0Z59t7V6yJE
 3eFJP+HgxHagsoLab6rMtbhBp+tseWE=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0f0537 cx=c_pps
 a=J+5FMm3BkXb42VdG8aMU9w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=YRc3SrtEWf1V0F17POcA:9 a=QEXdDO2ut3YA:10
 a=Epx66wHExT0cjJnnR-oj:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010069

On 11/30/26 7:53 AM, Shawn Guo wrote:
> On Qualcomm Nord, audio does not come back after an ADSP restart
> (echo stop/start > /sys/class/remoteproc/remoteproc0/state). There are
> two separate problems:
> 
Thanks Shawn for the patchset,

I tried it on my Glymur CRD, i get errors, are you not hitting similar
errors? Are you using any other patches along with this series?

root@qemuarm64:/sys/class/remoteproc/remoteproc1# echo stop>state
[   71.732839] qcom-sm8650-lpass-lpi-pinctrl 7760000.pinctrl:
__pm_clk_enable: failed to enable clk 0000000050f780eb, error -5
[   71.732862] wcd9378 sdw:3:0:0217:0110:00:3: IRQ sync failed to
resume: -16
[   71.732872] qcom-sm8650-lpass-lpi-pinctrl 7760000.pinctrl:
__pm_clk_enable: failed to enable clk 0000000050f780eb, error -5
[   71.732881] wcd9378 sdw:3:0:0217:0110:00:3: IRQ sync failed to
resume: -16
[   71.845564] remoteproc remoteproc1: stopped remote processor adsp
root@qemuarm64:/sys/class/remoteproc/remoteproc1#
root@qemuarm64:/sys/class/remoteproc/remoteproc1#
root@qemuarm64:/sys/class/remoteproc/remoteproc1# echo start>state
[   78.314896] remoteproc remoteproc1: powering up adsp
[   78.317251] remoteproc remoteproc1: Booting fw image
qcom/glymur/adsp.mbn, size 19781592
root@qemuarm64:/sys/class/remoteproc/remoteproc1# [   78.736970]
remoteproc remoteproc1: remote processor adsp is now up
[   78.737837] failed to announce new service
[   78.737843] failed while handling packet from 5:-2
[   78.758165] qcom,fastrpc
6800000.remoteproc:glink-edge.fastrpcglink-apps-dsp.-1.-1: reserved
memory is beyond device's set DMA address range
[   78.758218] qcom,fastrpc
6800000.remoteproc:glink-edge.fastrpcglink-apps-dsp.-1.-1: assigned
reserved memory node adsp-rpc-remote-heap
[   78.758405] platform
6800000.remoteproc:glink-edge:fastrpc:compute-cb@3: Adding to iommu group 36
[   78.759481] platform
6800000.remoteproc:glink-edge:fastrpc:compute-cb@4: Adding to iommu group 37
[   78.760363] platform
6800000.remoteproc:glink-edge:fastrpc:compute-cb@5: Adding to iommu group 38
[   78.761047] platform
6800000.remoteproc:glink-edge:fastrpc:compute-cb@6: Adding to iommu group 39
[   78.761748] platform
6800000.remoteproc:glink-edge:fastrpc:compute-cb@7: Adding to iommu group 40
[   78.762390] platform
6800000.remoteproc:glink-edge:fastrpc:compute-cb@8: Adding to iommu group 41
[   78.772502] PDR: Indication received from msm/adsp/audio_pd, state:
0x1fffffff, trans-id: 1
[   78.772557] qcom,apr 6800000.remoteproc:glink-edge.adsp_apps.-1.-1:
Adding APR/GPR dev: gprsvc:service:2:1

root@qemuarm64:/sys/class/remoteproc/remoteproc1#




>  - The sound card takes 5 seconds to come back. The q6apm GPR service
>    probes about 0.5 ms after remoteproc reports the DSP up, which is
>    too early for SPF. SPF drops the command without replying, and
>    apm_probe() waits out the 5 second command timeout before the card
>    can bind. If the card binds earlier than that, its shared memory map
>    times out and the card fails to come up.
> 
>  - Once the card is back, playback fails:
> 
>      pcm1681 0-004c: Failed to enable sck: -6
> 
>    The q6prm clock controller is a child of the q6prm GPR device, so it
>    is unregistered when the DSP stops. Its consumers stay bound, and
>    their clk handles are left pointing at clk_nodrv_ops. In addition,
>    the DSP forgets every clock request and vote when it stops, so
>    clocks that consumers held prepared across the restart are no
>    longer running.
> 
> Patch 1 polls SPF with a short per-command timeout before q6apm
> registers its component.
> 
> Patch 2 makes q6dsp-lpass-clocks track prepared clocks, and adds
> q6dsp_clock_dsp_down()/q6dsp_clock_dsp_up() so the DSP service driver
> can mark them lost and request them again. On its own, it does not
> change behaviour.
> 
> Patch 3 makes q6prm keep the clock controller device across DSP
> restarts, parented to the remoteproc platform device, and calls the
> new helpers from its probe and remove functions. No DT or binding
> changes are needed.
> 
> Changes for v2:
> - Rebase on next-20261127
> - Patch 3: Explain in the commit message why correcting the fw_devlink
>   supplier of the clock consumers does not help (Srini)
> - Link to v1: https://lore.kernel.org/all/20261115032027.414953-1-shengchao.guo@oss.qualcomm.com/
> 
> Shawn Guo (3):
>   ASoC: qcom: q6apm: Wait for SPF to be ready before registering
>   ASoC: qcom: q6dsp-lpass-clocks: Restore clocks after a DSP restart
>   ASoC: qcom: q6prm: Keep the clock controller across DSP restarts
> 
>  sound/soc/qcom/Kconfig                    |   1 +
>  sound/soc/qcom/qdsp6/q6apm.c              |  50 +++++-
>  sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c | 147 ++++++++++++++---
>  sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.h |   2 +
>  sound/soc/qcom/qdsp6/q6prm.c              | 190 ++++++++++++++++++++--
>  5 files changed, 350 insertions(+), 40 deletions(-)
> 

