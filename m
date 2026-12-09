Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820414;
	b=2VEKWniGrV3I446R7d+Ti5FVx0Au2Ur++TskIJurj2P5R0FIQ+DrlSSKBr8kXzO6+R9y
	 GbpZfmYeVXg0fWDJF9lsZnU2qT1Olq7m2GIo3ynQrc8Mxgubfwik1zctJTRlLkTAOYdKJ
	 z1hPsVRpUnSPfpfBurF3Uk0YYElPLn+2NgBvopIiNb3kFKPXpYq5+nN0F65T0oxC3RDF8
	 gvC3y/XQfyHaYF1ZMo1IqeTchQlcwPQJ4bf1doOSllRCWLTOBmBQFW2DU0xFKUtHfyW6l
	 WC6/4PdVPB5Us35Kv50sLvJrsMsJAxSLEqHzVPl7VRGhjmI9fqrwMykdmapoh5ftBdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820414;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xYsTbr+ZaDnVwss9p3jJFVIRhPS9cV63ZAq7iKISKPE=;
	b=lkDqKG3fvE8JJYCrTXLPdbzqy2Xw/AhCiYhPYHTUqEUTKFx/KcHTXt7mWXHcLLqBQanZ
	 Op5Rhmwx9lRfGnIcNLDmvBtbSndOPFemYp4l1gBcizCOWsMs60f737vgEFyMxvclsPKlX
	 SXUG/DsVs4m0O2m2cqPJJgiL1D/MjNnQfhKWlqO6MJ1olWTX/DPP0zN/Z0m3TtSNqZVpx
	 gI8A82IO6qPi7ckio9qeeUDqmQ+WkQ8PmnmOn12dQZMwvrX8S8598vbauv0geFMXBBETd
	 wYpFPdVKAv7XsZrlfVJnz2noEqR3h1ilV6Vbff16BFItE68Y30/yr3LulTyaqxmWvOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nt5aLous;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iwPMJvSA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE123606A32D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 12:46:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE123606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Nt5aLous;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iwPMJvSA
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ATB66010225
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 12:46:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xYsTbr+ZaDnVwss9p3jJFVIRhPS9cV63ZAq7iKISKPE=; b=Nt5aLousNJIqA1TW
	5elUCzBi/+HLyGvJqAvAbnTMi6KFNbpebBZdzp2GomoqMALYJ5J8ZLrpCU/1w1LT
	qpcHT1mOu5HsNsgS4AqVUaiAGo90P0yvjLD9VsZ9zho4rHrS5RLpDU3JlagAJI2Y
	RM92Qg9eanz21wNOkiy4HIN/HQRAjvQuoPeL232cv2exXRehDqn1saqsIbNDVmpG
	6nJ0sXVkFuAUQ239XJGQCEJxV5DGUrPCWE+VloU64R6h1DcZGgjHABr9QfRfwhdJ
	sp8cvWaOZnsn+PU5ruozvq37CIaeoX4DM+bXxHkgv2oyUt1ZLAxXxoPMumYxnUak
	PTTFgQ==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5918fng-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 12:46:52 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d659d9d106so17284137.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 04:46:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796820412; x=1797425212; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xYsTbr+ZaDnVwss9p3jJFVIRhPS9cV63ZAq7iKISKPE=;
        b=iwPMJvSA+WGqo33JC1YDJD5qyl7gi3a7+dvPwpSSsmXCw2Aj0r+zmC/FpoQpGZpdQf
         Ef6LmMRrOadRcEXjyXK7UTd+dTl1FaYbGu2jwBDfGwmPCsT4MUcGzVAXMs9FfQtLN4uu
         qZfO36ugHzC7eZYjUxL3opWPB5YG6jW+/c1dIRS3roLl4pGAoeAIsVGH9U/Dl+errsTO
         +KLPvNXtGRUgIk5s17DtMtmWCtc+UikWNJszys6kV+mrEoouwqRGnRQj6rV5hNQSb+5a
         1OtXdLtcmXoMH+dpCoypKP8XPXTltyhJrKfAkNWUao8w+AIAUCKBNUIvQBeo23o788f0
         ZdZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796820412; x=1797425212;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xYsTbr+ZaDnVwss9p3jJFVIRhPS9cV63ZAq7iKISKPE=;
        b=LvJ+/hand7EzypooVsE14fYm1YEMF83Xq64DSrXVofYNNF6+vhI0MGHUarHBcu+wky
         4fdw+bPOECoeR+4WqYmCMcE5T2lqvnrmxnT0P1TlZtAMrVobWtNqJhLVv+HaLMyhuY/z
         buzE0r3YByLEX52kJMt2Ru/ZzxDZMwCYOM6K6WsMM4IToQAVbi+Wv4872CynzQ01FHLO
         aXnYWR6duPc8YKEP+eBXz9JAUxM3Mr6HpH/JmaWgzoeuV4Bgqy8IHrV188zlB5z6f/5Z
         95vl2+289bWlDIF3r0gRWml9osiKdRFeWPA2/Rg9Kd8uPpGGSBMDaU0FfsLQd34tlF73
         daqA==
X-Forwarded-Encrypted: i=1; AL+hErHDQEz2ZaLgyzQ3RbJzatbSzGKvg0PHKW4jZoNBgHb9V/tNrR98E5G+zAIC/IsYnNXMcP9OdakZ20+0zs6P@vger.kernel.org
X-Gm-Message-State: AB4q+uE2Twrk4btflIW/dxgIWmCpAfosjByDtM51UyJH1ZbeojNylrEu
	m8lgDc4uic8/vjpyVCGK3Q6sJkXA+0Vbh8nVowesIbRdjLeSgERFj5WwgeOBjTGpWwj0YdX3kED
	QGY0XT32DR7Qw+yaIE4zeQCwsCP+GMUHzhWTcYDcTUwE6Q9hlP2Sw91FckX9vCOzEFTAZQaakYS
	cN
X-Gm-Gg: AZFdTZd0jtt5M/UCGrzJz993IWpI4t1rJMhdDphZ2Ub3d/ok0P/ZACRb6r9MQ5Av6eb
	mZgN0qK+8qybePNvUjuTDmh0HS28oEsQaEoGReXU7PBj08vAlg3rNKCrQQ/8/6XeoPzTMAHHp6Z
	USBrr+ZQCCjacea1Xdbohz11O+GqF14E8PsLxe+D4Cugn5N6Ku+W77T4reEyP9j6aj1YqyX6SXR
	hzNA61BytcRTUVrAB5/x64y6u7V1abigyEqSHGBbKbHpxKW/4h70xfkk5imS/tB2HxyoMjR4QES
	y6v4em2PtibZK5csp2GsWpG880usIQNQcdFq9uynxzIsRCfdlpqvvN82swR+pEqPwrc0d6RIbIm
	08FxjGkJpG5F5ftkTYP250HldG8dFoTIBF07xyLz0hYcksIxT5QJiESB38GSwEfaWY9ho/Q==
X-Received: by 2002:a05:6102:2123:b0:7db:1a5a:e397 with SMTP id ada2fe7eead31-7db48f930bcmr781141137.3.1796820411732;
        Wed, 09 Dec 2026 04:46:51 -0800 (PST)
X-Received: by 2002:a05:6102:2123:b0:7db:1a5a:e397 with SMTP id ada2fe7eead31-7db48f930bcmr781115137.3.1796820411305;
        Wed, 09 Dec 2026 04:46:51 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6662ec2esm701012a12.8.2026.12.09.04.46.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 04:46:50 -0800 (PST)
Message-ID: <5bf9022d-5438-4c00-838f-59990f98024b@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 13:46:48 +0100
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
Subject: Re: [PATCH v3] ASoC: qcom: apq8016_sbc: fix mi2s_clk_count leak on
 startup failure
To: devopenm@proton.me, Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Stephan Gerhold <stephan@gerhold.net>
References: <20261209-apq8016-sbc-clk-count-fix-v3-1-5bd10ef1b827@proton.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-apq8016-sbc-clk-count-fix-v3-1-5bd10ef1b827@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: RsX8M8jet0bF8OBH6P2V_MiBRgugSaUz
X-Proofpoint-ORIG-GUID: RsX8M8jet0bF8OBH6P2V_MiBRgugSaUz
X-Authority-Analysis: v=2.4 cv=B4MsQ+tM c=1 sm=1 tr=0 ts=6b194dbc cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=Pakalu5Lq3yXWgWnsyoA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0NyBTYWx0ZWRfX6lFpk+ca1iGn
 J5ofxwH7btH+XksFg2SlEFVvRyviH6LomWsW7nDpxO19oGpmZJBetYzmRQTiCIUzvL9xoeqwke0
 mhZWSXs1lN/Vr+OtmIeG92SDl9kdglU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0NyBTYWx0ZWRfX2wWEhAUEmw0D
 kwpltx4Srg1Ze5ynaPtV0bDwrxCv3pC02LpgYP9OKjzBi+jUG85e03aph70i22op0gaPWvZlBlX
 BPB7CPYcrALGZHAqj9MDykxkVJsxVgs8XebzuSpQewtUuPY28Fu/pNxCsqkLPgcdnGbZ3er2CQg
 VQ5SHodBjKB6299PPKlg0i4BlBic1rdONqZ9c20UeB/sR8BoQZzv9iuLwMjLDcfRwhm9GnxA+k4
 WTFi8xopLxAbju5J69ht2KrKiNmig82qA8SXCYTLo1vNax/NgvrfdXxPAgf1O4x5gzHX9HmYIZd
 NMusVNOBLFqinGLSpsUZBC+cfIN/GEg7SlrQiIQDXC/d73ijhcSTC7t5Sf23h9EZzIp50/NWdds
 edbKSUdh1iP4gh91VF/jNvkdSFHwVeot2/dG2+R1O/KekfWBVj6QIe3ctpPR0F+w1Md8gqjvpVe
 4LB7dhaEFgcHGmvJ+MA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 phishscore=0 adultscore=0 impostorscore=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090047

On 12/9/26 1:04 PM, Devon Openheim via B4 Relay wrote:
> From: Devon Openheim <devopenm@proton.me>
> 
> msm8916_qdsp6_startup() incremented mi2s_clk_count[mi2s] before
> calling snd_soc_dai_set_sysclk() to enable LPAIF_BIT_CLK. However,
> ASoC does not call ops->shutdown() when ops->startup() returns an
> error: snd_soc_link_startup() only marks the substream as started on
> success, and the rollback path in snd_soc_link_shutdown() returns
> early when that mark is absent.
> 
> As a result, a failed first enable leaves mi2s_clk_count[mi2s] leaked
> at 1. Subsequent startup() calls then increment it to 2, hit the
> "> 1" early return, and incorrectly skip enabling LPAIF_BIT_CLK.
> 
> When mi2s_clk_count[mi2s] is non-zero, increment it and return early.
> Otherwise, call snd_soc_dai_set_sysclk() and increment the counter only
> after it succeeds, so a failed enable does not leak the count and a
> later startup() can retry enabling the clock.
> 
> Fixes: a78a42fb48b8 ("ASoC: qcom: apq8016_sbc: Allow routing audio through QDSP6")
> Signed-off-by: Devon Openheim <devopenm@proton.me>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
