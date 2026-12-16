Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412483;
	b=1w0evMKCFfAEHZnSnnvG3eMDLxA+WbwCC9sSQh1NOVwAbD7pgl4G+uHgyyWsy2Da4OFf
	 75i9RTtUcon3cLLQbEeUW9KC2v65qCmPppvD8uAf2m5bK9ROh5CPZ/utrMqR4ZA80+f89
	 LJO9RZ5oZfSN1u4MLWsHbHVOImFQzHBoE6I+PMm2tl8enLWwFhqQkMntFJgUnXAAUq5DT
	 3YBFwY9OgMCA0J8guV6DolJFfQwaSWZjMqbGE6Hk2005ke0stH++6gwkqvYTQn77QTn6h
	 FgqgFRJ11FEhto0WRj1/LmwPnnHZm6OctCxp9InPtVoFLpKJcp0VPS6tmhueohxZhGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412483;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZvK8GgHfEuFEjMUvRz1F0oEaAFvUhzWon2Cr6XWiyzo=;
	b=fut4zqeGgmv8eAn69KOlLjq701oG3jdBw0XtuId3pv2qjEGwQxJ68GBpqg0bVvC8RYhD
	 6hV6i0Bhj0dwecbpYRb83BS6L1CkD9LViLwCOhS6Efnmcira1nDcYNOgt3j2R0AaWpJeQ
	 gBSWFi+tYW9MhxaytLYAXTaIesvBywxHONm8zgJZrWge+NMQmuGU2Par0FczlrYLnYP87
	 2O43p8/IemSr4ovRqdpG9S8HxZ0THAkfy3aY9kzM9q4Fufu0wgcraH6bf2nE9PCuMIXUr
	 ofhtXN3O3sDIRylvyjJMpKrWHMaKJYobN+NgAgCJuERlv5nqgnbinglsszuainh5o1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I3zDqYZe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=enWK0F0j;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E927E606A321
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:14:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E927E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I3zDqYZe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=enWK0F0j
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BEPx2459272
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:14:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZvK8GgHfEuFEjMUvRz1F0oEaAFvUhzWon2Cr6XWiyzo=; b=I3zDqYZeoq5kpzn0
	rBFt1HBWwlp8FwIig9gQbFfpDc6+fAwdYkcJB2PetQtl6TDs2KjppUIH3LnQKv4Q
	885CnAHrNwwMaUF2yyQEkjudK2jQF5TgY3Lf/KWPDIooW45P17SUK7S9SyJ3UwkI
	kVHyt19HPckIzizCq3B8NlzySfc5izFrFVKj18mrMHNClwY/Ph+E5SvXz8AdxKPn
	FdjbRxrH7f1YlMfEoESLfiwzD8FbctSr5+8quUp2WwCuieshywcYhtEEnAV/s4N7
	ZuD1b+XnTXOTJ8ougoI3W0EAl40wsOwmGQru4Qhy0M5SKXD0lQXXt605Lnv2Nvov
	4Bn2cw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8v0up-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:14:41 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0578f1d51so24544365ad.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 01:14:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797412481; x=1798017281; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZvK8GgHfEuFEjMUvRz1F0oEaAFvUhzWon2Cr6XWiyzo=;
        b=enWK0F0j9Y3K4/lFa1kHrcUcskihTSbP/ExmBOd1wvyJAtiN350cLcNmnLAfCHP/B8
         NBL2SYBKOLwpuzcWY4K7nwXne76TUCiux6nv5u3kfBP+npgff0d9r2SX7kD4G9CZoJ4E
         y//uUk2+/ec2evU+W0hNT9ACzs/aiCK5+371PTtKMuSpyVK8fmNAnAzRJil8AFwwlVzT
         +vLuFzZNnzf3KiWbAT1LQMSFF3tmfXu8/K4JdL3TSDIqRC9sjDY8FIbh12D+8AAEeJ7H
         up2zrjKmOHiVu9KTIGaHaiL6Q5XqQckA7G+PrO7+9NnkCTns5U4O0eRbdp3ACTJ9sRUP
         pB9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797412481; x=1798017281;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZvK8GgHfEuFEjMUvRz1F0oEaAFvUhzWon2Cr6XWiyzo=;
        b=IXV/2nlIxH0qTazXvZfhXkTEBcPq5de0+6dTxo9VsyhLsGG/S8I/1x8+krJ5cGhZ1J
         L+GX3CRYYjEfU/lSGP8qg0WuPZ+39OJ8jAhVQFHuDA5S2jCyWA1zmN2HZU0PA+dG0Mgr
         4P/7McZHW5EknHtEWoy82ShS167sQlsMsrIuwkZvfrGGGBBfxiR151nz+oJg6sPfvhSm
         LWpBB4ShE0Jl6HE1tldGfZxP/NIpcEWH10ah/Oi5M8rb/IMjUkW4mje2v0mNXaIllWBF
         TDlPS3k5P/3jBvbWoIUZjPINWRBXTbysaU8fiBwIZLqoGCNAj7QvB2Z1GmgKQyPCwEcb
         mJCg==
X-Forwarded-Encrypted: i=1; AL+hErGn+G9Q04f/aEeMVCmPVt3c/dTJ5DwL4ku4O2LLBGgQTBzYXfVJCa0pty1VL4v38ORulLRIeP48lqLCL1IK@vger.kernel.org
X-Gm-Message-State: AB4q+uGDOYQoVaHpqFNmHFUKpKgZpZOHouRi1qbCxmKxVUfuTmrKwYTb
	/CpvoDcCWBX/TC2Py+b12NLo7D1AQppPM9yukV0XTvVwfQ2Udus675zWZ94OH+0sfoML6tYmRKT
	k/ogqkDROuQr+oBeh8m9WxpfkpjUVLI2OaJ10dk9lKCBG4JEPa/jkbkEv7C3v71KeKvfW
X-Gm-Gg: AZFdTZeDzwoZYkn/y5/n8AY+bEbqy0sxpyIbw2h7VhPe60KxuyTfCFspsODof4LNRp5
	FGqmTCIQeUyBzem1FgeKdECgpPyirwUKyGhXKi1FHnQE4S0NcUn0KTis7eCa+GfyJ1Etyj9msjZ
	aFzm4TyLOYSF7ea1My5eTzO5/VlUJ5gOm2Vvbl/UxidYNEXaEgVYMDuGUIeGYmZImMVV5WuhKXq
	rBuyML7d0gQonT4ptnPW+kHt/yK8HJB9IQ2sdeCso9LEVBE5Hi1jCazI7glz/1SgpmmcaS1mZKZ
	zv3lRjBWkHHDwYm4h/c7xtEO8WruwWfzwoNRUnKXE7OlV8okiuK450irm7gG6+KSAInFl2yhmIf
	7d7L6KvC+1lNpc0zXBzF0TCNq44c7NJHQJwsvHZTXcWj+DE88GTAs9ZgzeMhQ9dPecTCvPc3v0e
	943Gx1l39RvaTS
X-Received: by 2002:a17:902:e951:b0:2e9:4175:3077 with SMTP id d9443c01a7336-2f52122d730mr16974885ad.15.1797412480511;
        Wed, 16 Dec 2026 01:14:40 -0800 (PST)
X-Received: by 2002:a17:902:e951:b0:2e9:4175:3077 with SMTP id d9443c01a7336-2f52122d730mr16974555ad.15.1797412479937;
        Wed, 16 Dec 2026 01:14:39 -0800 (PST)
Received: from [10.218.21.189] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9f049sm44393205ad.47.2026.12.16.01.14.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:14:39 -0800 (PST)
Message-ID: <41a09053-3409-4cf2-a17e-e5713cdf7afd@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:44:34 +0530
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
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, ajay.nandam@oss.qualcomm.com
References: <20261130075333.43354-1-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
In-Reply-To: <20261130075333.43354-1-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b225681 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=zDu52E-jlhwVyFZf42IA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: zqOxcgwX2v_M1i06LPLpFhgBjrntuBQT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNiBTYWx0ZWRfX7ztJgf3QK2D/
 +rQUqznl6gtLgD738fJCAuwXnRMjMKa9tZnsktYjWv3FWo61ylQoSNQv+157P5gI9nyxqW+5MfL
 GDEOPK47Ei0GtLWi86quaNu2LCngrZY=
X-Proofpoint-ORIG-GUID: zqOxcgwX2v_M1i06LPLpFhgBjrntuBQT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNiBTYWx0ZWRfX/7YA0R0W75tG
 p+mSMZy62Nlo9c+k8SomfCZMrb48s4yTGr4/J6zslTsiKKJBvJ55fpHhoecX3ppw/D2kIUN84Sw
 DApM1iHwxL9Sir2DuGMo4nIR2ri9Z8JkWu1o8Pd//b/nbjnF62A3x5Vicn6g9ZrLZqpD8QE15s9
 96FnwXwRmWibyl5D+K9/cct5x3fsr3KL7O5NDh4FArGgS6R0ca/PIrwIA9rr6c9INZKC616lDLW
 tdfhGZTF+Pnd6aDZ8G03E60oY9WxaiQkG7qlf227VlwY5SgmwKYz07IEdI0o6g9VUdBiMNqCB6J
 SRhOr9zJJmSzhNnjviqLWFyySwDAb0G0INYT/wtBsFl1YuLavNJ0utpNg2f3w5ewpznqOMdosg9
 mwQznAh0CJW5WZ25zcRhrwCulDVbhPNFwieET+akViqcta/wwDKzutJZs8p3ngaT0/yp/bNmJfp
 8GnywG+bS+0Wpu+9x5Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160036



On 11/30/2026 1:23 PM, Shawn Guo wrote:
> On Qualcomm Nord, audio does not come back after an ADSP restart
> (echo stop/start > /sys/class/remoteproc/remoteproc0/state). There are
> two separate problems:
> 
>   - The sound card takes 5 seconds to come back. The q6apm GPR service
>     probes about 0.5 ms after remoteproc reports the DSP up, which is
>     too early for SPF. SPF drops the command without replying, and
>     apm_probe() waits out the 5 second command timeout before the card
>     can bind. If the card binds earlier than that, its shared memory map
>     times out and the card fails to come up.
> 
>   - Once the card is back, playback fails:
> 
>       pcm1681 0-004c: Failed to enable sck: -6
> 
>     The q6prm clock controller is a child of the q6prm GPR device, so it
>     is unregistered when the DSP stops. Its consumers stay bound, and
>     their clk handles are left pointing at clk_nodrv_ops. In addition,
>     the DSP forgets every clock request and vote when it stops, so
>     clocks that consumers held prepared across the restart are no
>     longer running.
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

Tested-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Reviewed-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>

Validated ADSP restarts on Glymur CRD with the additional SoundWire 
recovery patches and Mohit's GPR callback fix. Playback and capture 
worked after recovery.

SoundWire Recovery Patch : 
https://lore.kernel.org/all/20261214-sdw-ssr-recovery-final4-v1-v1-0-79dcb5b3d7dc@oss.qualcomm.com/

Mohit patch has got merged so not mentioning the link here

Thanks
Ajay Kumar Nandam


> Changes for v2:
> - Rebase on next-20261127
> - Patch 3: Explain in the commit message why correcting the fw_devlink
>    supplier of the clock consumers does not help (Srini)
> - Link to v1: https://lore.kernel.org/all/20261115032027.414953-1-shengchao.guo@oss.qualcomm.com/
> 
> Shawn Guo (3):
>    ASoC: qcom: q6apm: Wait for SPF to be ready before registering
>    ASoC: qcom: q6dsp-lpass-clocks: Restore clocks after a DSP restart
>    ASoC: qcom: q6prm: Keep the clock controller across DSP restarts
> 
>   sound/soc/qcom/Kconfig                    |   1 +
>   sound/soc/qcom/qdsp6/q6apm.c              |  50 +++++-
>   sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c | 147 ++++++++++++++---
>   sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.h |   2 +
>   sound/soc/qcom/qdsp6/q6prm.c              | 190 ++++++++++++++++++++--
>   5 files changed, 350 insertions(+), 40 deletions(-)
> 

