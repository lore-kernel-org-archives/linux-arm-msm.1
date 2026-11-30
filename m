Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796015832;
	b=xRGsYjO4HYCaxzaDKc+h5/d2lmhrWYPJKJXmNJj++sdCjdJswripNtFofoNFmHeKLfEV
	 wQC6K3EWcrxLcEGhoEfQJOUmq3Zt0qBisanR9vTJ2OVVwI579DVe1qATDp5TJHHp31pT2
	 EwFUi7RB7XOMdFDEyONBlEPGhaYmPUu6gzsqMyOm7joq2HfGhQAKweARLshCUELAwrKb4
	 WDlC+Xojq7KNMZGVs8pNxYepuzgq35icUh8zG4eNIcfJCXBNQZ6QFII7Ikl/D9byk+OaS
	 oszRLAEcl0TvbJhUOO1pK2wvlijOh0J87cNveOLQB7AwVOr78Mc1eJzvVftjAzTXeeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796015832;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BdRuGl8etGN+UsBG6j2SFnJWmfkzRUGZQ3MMX0I3QD4=;
	b=YBPFy3/t4u7NkRj+3zrtvFFgX7f4l3H8gcfdhrhpF94ATgdMqPFCQ8QKG0wFWwfRj/YT
	 17YPuh1k7k2ENtnNLMiDmIMqz8kZoISAJgESYv6B3Hc0D2uRFQiJeHwF8NXSR5OAVKCjv
	 VOFWXxyst4R1J1Uvh5w6iAUUfaX+QZNbO5Sd1FDqHzV0le05+9td5yQ77+0X5AlADAzz2
	 FAcAFGpExRCQdBRTix8LMZRiJ7yooUzHlAkdiPQKH5ymNpk/uDtzoNbFhC/VExZUY9sCb
	 FCr8bur2urKsO66mA4+bYuhDv7owAdNxLEMQi6ZztiaYOGdwG6VCWL8yjsxogi0BLgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nmpbs0Hv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iRs5goqr;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2A14606A325
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 05:17:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2A14606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nmpbs0Hv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iRs5goqr
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GawK1152368
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 05:17:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=BdRuGl8etGN+UsBG6j2SFnJW
	mfkzRUGZQ3MMX0I3QD4=; b=nmpbs0HvKiUlPjsb5Fg+8HtoR4efAt1Ci/rTKeKz
	eXeWLBWcZzKcewZ3mlCg5fVIKElGCsLjuzK9pH1SwIt0nqjTbLmdTMRNbLjpvyly
	Vxi3APAAxlIygvMVuekcEUvDiBFAuuCQjPvv4OVTXyjTGRInsTbZYbunxzVU3sn/
	24OASqVPVF1RlnfeV/mUAhXM580fHeBys+gUQNVMRxk5HUS8DCaH2UH+aXWxaQ8t
	0Hr/vkJbRRLdKeRDpEgk1wd04k8f9X+bGFlDIV3U/L+f9ZNk7ewfCOC3wWa6w1tR
	mC9/AeQIi9ljv0SAeZboKLbQqyjTyw/BEyeGALZw9hPzNw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qqempkt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 05:17:10 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-33713e5e6daso15420188eec.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 21:17:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796015830; x=1796620630; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BdRuGl8etGN+UsBG6j2SFnJWmfkzRUGZQ3MMX0I3QD4=;
        b=iRs5goqr4jSsr1PUS0m7B6dMr1/fzR5rG5g1c2bVNXO/88htMZ0672CDqNm4D0GeFB
         0xIl4jiORHShKWmp3+RZooNd362JT2nsAdsldR94nTpNHlbdbdQmh2vNVPwE9p/WpZVy
         lOiuPFwi0VDVlqm2CfO4GDLM+1MYHTKRSsukeqkB6TvN9jRp7jMS9pZrdyUlpmp8fKwm
         sRln41uTcPeZDaNGnCviUolcDEdlKpRmopY9UVrq9S+Z1cZAxcA3vAi2peCDuVmYsT1K
         kO+3Tf84KUG9KlO0H85JNiRE2hOpEfn7ldM27TfCPw4renbBvlnqUVbEX/MXz0OCCuKb
         aq2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796015830; x=1796620630;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BdRuGl8etGN+UsBG6j2SFnJWmfkzRUGZQ3MMX0I3QD4=;
        b=iS5KG6PO2ToJolw7I00md90uCO0EmjnWc5DtNbZWoxXJs3MjWawlofzDeHWfUx6AdI
         dEhDv3oyNYobDkl1a3aabv/6Ek0j42BkMt/lp90nhKJIGzP1CSE8/KyTYyL55TjYztua
         Y7msxrcXMH6Auh2/kPoDg8OUmA+OligsCS+LJrfYVORi58+3dZ2QdThpsqyXfWc7FqE9
         6qvEbg74VziWPdU6c5fW/DkHSRU26yPm/b1i/E3Du+J6IIfiYZLFV4KzzI+nbab/ycQm
         sT+nuH1bn9QOWISfKNxR4BFe4me9CFkffTRbSz5rBmu2py8VlY6/T36HMRDItM1XHpN8
         V6oQ==
X-Forwarded-Encrypted: i=1; AL+hErHBMzORRH1YOKcKi6xCYFrFwKz6ioh/oOfM7oOK8ym+kU6zGOFy9Q0lQKwo8qEsgVY34oNH4k6EsO9BWE3N@vger.kernel.org
X-Gm-Message-State: APuU4Z+FMNLvuEDarOnt4lNpADdXuq0YWpJ5pgrs1+TPxOmrY5+HB8jk
	KB3OCPwenUhdoCOpzX8Aowb5NSCfD5RISkfjAhvXZhqATPLeQ/ff27ehU+MvUJo0WmNS2i/f1Di
	jNWpuY8Ou5MqGfkGagTPbELvrhHOvchHDtlzwqtxsgoc9ol0/p7ncEz4Yl9rbCuGq7wN5
X-Gm-Gg: AZFdTZez4NRsmsO6ZWCqwitsSerDQXq3t+bcJP/qhbnTQfCfqHOJ1BxYia28Uua4HL+
	hJ4R8lzqymuoUz0n0QZRVp6XoKUEchuEm7qRL9MH9UixRmvT+qFR0Jx6Qfij8pXkanVEDIVO5Uk
	Fn0/SLcjECY3GiXlYKjMI/ewimMEmUCNwZHY6gNL6ENnrSkVc4gGtd5XW0EmKLV48h97P23EyGC
	pkdQTtuzFdQYB2hIOpVEEbo+C4dZec5Z5uaC+SNsqK/vjUJVyzHZuD/TYLYfNcTa77BahOEF2Kt
	DepaP/sg2qWV7Y55+n/arxW8e+BfUtuPJMZWWUa/A6ZynPOiDmKC/dCERl5jaNrtyz57FJi04lp
	hL7WLluWJ8mtnOpJ4TBN2fNFfltZl1n5H01Siaf5qlbX1gzL88YIdFJcovAQmRkOYejI15sPUMk
	hNBvJin20fpDWQcHpn
X-Received: by 2002:a05:693c:69d4:b0:36c:a154:db1d with SMTP id 5a478bee46e88-3856c6b41eemr30924528eec.4.1796015830089;
        Sun, 29 Nov 2026 21:17:10 -0800 (PST)
X-Received: by 2002:a05:693c:69d4:b0:36c:a154:db1d with SMTP id 5a478bee46e88-3856c6b41eemr30924516eec.4.1796015829643;
        Sun, 29 Nov 2026 21:17:09 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3866f299d0bsm83461007eec.19.2026.11.29.21.17.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:17:09 -0800 (PST)
Date: Mon, 30 Nov 2026 13:17:04 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Mohit Sharma <mohit.sharma@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] ASoC: qcom: q6dsp-lpass-clocks: Restore clocks after
 a DSP restart
Message-ID: <aw0G0EFUuE8D0Xtj@QCOM-aGQu4IUr3Y>
References: <20261115032027.414953-1-shengchao.guo@oss.qualcomm.com>
 <20261115032027.414953-3-shengchao.guo@oss.qualcomm.com>
 <179570543630.142532.4469079087447157143.b4-review@b4>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179570543630.142532.4469079087447157143.b4-review@b4>
X-Proofpoint-GUID: uORZ4bEzpzFbGJc2w4WJraLbA4qJRkYv
X-Authority-Analysis: v=2.4 cv=Uv/2pOwB c=1 sm=1 tr=0 ts=6b0d06d6 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=4Zr6LbBPiZVBqX2TGIMA:9 a=CjuIK1q_8ugA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: uORZ4bEzpzFbGJc2w4WJraLbA4qJRkYv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyMCBTYWx0ZWRfX0/HoCiORBpoS
 2RXs4R5YSZnqvw+6lpmKQ0wLMbTGJ0AWOkDm43UkFxAzdyyOfDwVhhzFrBBId5Iq0BMCPUlCOQZ
 J0rNjFmB9w+4ma+EDWy3uYZETuLVEqBxvSP+utG3qqQllUniP0bRn3mjJ+P3aF4BZqsO2S4sLiQ
 WUsSZzbYlZ4T3V6DeKYPZ7jmBu6pTUZRI4cRw3xi97cCCSZVWTlIU8q10AsilLi5PM/gDa1BPdu
 HtRUybq+SFhk3lJKT6BKWvbxgTe9iy/a4/JRqtOaKJx5fMnkeibJNUNAa1zQCBO5E+PRC52uLnQ
 qm4T4Z9p+0KKc9wEExfQPIyfrxvhjvpLkvLx6ANYSE26FZJK0NemuL5q80/R1RAWKH6x/BfwAyE
 tEWYLANpiyng3Cv/wfUuPG75ipihrVijAh+IIJ5StRzqEvtRRaQih3GMjq/0EcOnCtWyjwaA65G
 S1R3LEy0l4ukxQxIW0g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyMCBTYWx0ZWRfXx1sDqO/YHEIZ
 KOaVg+bH69DRyRYQohEJnUbXfMoQ4EKL/I9KpzKqtIGHBNl/PNOyc73Y1JTNrAq5xA0gLoAkHGJ
 lPnXi2JJ2KLjQMSs5KTdo94mLIM4EDE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300020

On Thu, Nov 26, 2026 at 03:03:56PM +0000, Mark Brown wrote:
> > The DSP forgets all clock requests and votes when it stops. A consumer
> > that still holds a clock prepared across a DSP restart then holds a
> > clock that the DSP no longer provides, and its later unprepare releases
> > a request the DSP never saw.
> 
> This doesn't apply against current code, please check and resend.

Thanks for the reminder, Mark! I will send v2 with a rebasing.

Shawn
