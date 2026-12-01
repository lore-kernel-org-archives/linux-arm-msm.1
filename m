Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145440;
	b=NTtOsDWt3mEoG4XPqiMtzG3cJCfBJCVu1LqfFKOycBF5c4/BQUNaMYHIcli8wN1foVG4
	 gG+Eu1GHFEW/4+Ye87AvoxU4JfKfr43ab9BwCOZM6nlR2aoiWYLOnBwAq+GgiYcIGhyMZ
	 KlQW654gtb4CdXx1MBaSHgqpecsrsmEqpz0vUkF8OejLgaNc2J5hrz7GTYhYHEk6BJjaW
	 zMLGJAC7JKY11UpulKzpYEH9QcQJickSqSncB7bj6WrtKpHYEEV2GQOryWjETjM/EdCYD
	 CXTQ4yagphJWswn5DAZXypsN/ltmeGboRtBbkN7DL0HMViia3tMu9QmuxK8HO+nWT8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145440;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0rZcfyL50H4v5DdgcweW1W9F6VtGmcyODe8jmI0U3KA=;
	b=jZmNKWpVTzpyyE7SZRULd8Aa5eG+ehmlP15X0srjBTPI0hF3RMhiWXISfQMAJW+l6RqM
	 DA5FqiWAC0uND01L6skglAFRYgrGqbnaazxpMHBUBhtIgRqws4eIgpRHdD13uUcb7mVMI
	 hf5MGV42FovWStiqi5eSU8JHouyGmZk4ehYAF6C4DgD69Az8R7sliHPJnlbW2kkT5qzjT
	 NDqqR9GLwB9xXBr+8RnrD4+6Y4FImin3D5e+/Ov2gMgE/I+Wy0RioURB/1G2/Nl5dfygW
	 bWjzd6IYeTdgMFApv+yFAdW5TJebgTCHzhM8oMnUezkUmSpW+cZ8OTpeuGsONFOYxeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RTC4wW6W;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CbEDq+sH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5839606A331
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 17:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5839606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RTC4wW6W;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CbEDq+sH
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6e3O2347303
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 17:17:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0rZcfyL50H4v5DdgcweW1W9F6VtGmcyODe8jmI0U3KA=; b=RTC4wW6WeaEXkRe2
	kecxInsHLT1QKLScswoawofzA/GDcXw3gf7b6m3Y5Kv3GQ10c2NOV+9HMtJoZtLi
	Xvcy8WnZohdTdEOWvBXNxHdXj2qh8sXr406WWq8QXyvedA7Ji3tXF0+BThKxbjbJ
	18jVDTsrcKOnMrMoWjKm8nsmstZ66sznFT/Twg/T4naOrdVdAZ5wKjoqoPfiPogk
	xv3jLWrSjIaXGC4HwZuMm333GpmmyLfyf2ONJ+UfMyPHul/z6XWj95UlWhfk0IBi
	ItRBb6GovGLbolS58/DemzVgr2esPV/4wCWDFsGNmNzo8BWI47OQDPTzk/AY24yX
	z+adKA==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadjntp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 17:17:18 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1383723dfddso12225504c88.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 09:17:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796145438; x=1796750238; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0rZcfyL50H4v5DdgcweW1W9F6VtGmcyODe8jmI0U3KA=;
        b=CbEDq+sHFfXKttFAK1Z1i7NoITO3bvdFf1sv07b7AJZ81dutKfXgTsB5JJK8YDbHsp
         xu/DSfz8oGNMiFf76MVBba1V500VwR6DLsvFHPP8z68kFmOaNr35DdBWfs3Sf0XhWEPz
         GhQ5p3bn+ufqGRN8dnPXzRxuJb5Sn6j1pH5YFT0/mkJkShJngiSPtKJA1xM+CAj6ywXk
         /TMCg25c9vcM9EZW6NfAmlcIWEB5SF2xA8N7ZSCWxsaA4fXBfa5vMOAtKZpuofHmLpuR
         Btvqg7Jkfp1uppmKtED9kZjtTvioZSULpO1FG5qxH64hVpNuxZCpbvlY/YgaOp+gabI/
         7XPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145438; x=1796750238;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0rZcfyL50H4v5DdgcweW1W9F6VtGmcyODe8jmI0U3KA=;
        b=gZgpvauycBa1bcF/H3nIheN5EaJL+KGGYt64ei5ITWc7ITps78MCnugt+zGIjOZmvj
         p+aDOfr+5/mPf/vtGT5YqlXzEpDxmvNSwvAW9ZCRlXpWIRlVJg2a6WjgGA5x8oQlIiQd
         h+v6hk6VTsLdl71Wk5ihXLxfJMh3la1jhSDPVqV6yYybmiQjenx6DzOQS/PI2YWIRcWH
         weHH/9vhiA2LCJn23k19rmviN4cxTTUNzhgOg8/XIikAifFwAqwi/pa3F0p9o7PyUWEk
         q2ywj3eCqLVPxvL6MldwGQi1/AJya+lgeylWBkewxEPEwLv6NBIaAQc31z/MvqlNJWtS
         RQhg==
X-Gm-Message-State: APuU4Z+k1jApjwfBAoUlNEWj8pybYaRAgcFGlMQ7XtKhviKHqLNDsQWA
	UneYvQrbSVD9IBwMOW2io/3QKGQ0IA/fpfGBXyu8R0o6FhkcypW8LsdI/+EFCofJDBF0T3BFTKj
	xOsZ8kE1Hbmz0KYN60Z5jjelvmg3+OrjV+g+84XF4JGZ4aRF0RASLQOpX78UKdARqGDM2
X-Gm-Gg: AZFdTZf8eIyHNUPuCY5KoRjEAugXlg3y5h34nZYEhx/6Mnk1Ff/Ac92i26fq0Vrhiel
	/Zg6q+cR/cjPkGEnvrgXKa+uSoQP6rrk8hkT4gEZWjgpjzLYY6MoQEg3wz3Ogtsh5FBqj15/cTO
	sIqMMFUnaovUuz7qd2T0T44yhHkxM3rLUh0mpNAx2JF3L0Qxj3sWKM4Wzuo6J2NTfMNZUaXr0+E
	dd226hDKWtRxI6jcjKTKzxB1F6nSu33IMZxjSN6+NHDpfa5PYgldI0VLmDEYgfJQdJOfK262xly
	Ra536m163kLbNyOpWhw87ZecJfjpshTSWWhPpmhv8vE8BUcwS+RX9QEoF0SFQ97o70I5TxSa6h8
	1qu1oXsozWl0aasaNYX1FBiwL5D3AqIoH1tRc9S2ehLWn/IAWExn8AKL0bXKygV1Zql2QVs3Dxc
	DHaAS0ruwU
X-Received: by 2002:a05:701b:4502:10b0:1b5:747f:95e5 with SMTP id a92af1059eb24-1b5747f9673mr25894645c88.7.1796145438190;
        Tue, 01 Dec 2026 09:17:18 -0800 (PST)
X-Received: by 2002:a05:701b:4502:10b0:1b5:747f:95e5 with SMTP id a92af1059eb24-1b5747f9673mr25894618c88.7.1796145437628;
        Tue, 01 Dec 2026 09:17:17 -0800 (PST)
Received: from [192.168.0.112] ([124.123.195.248])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm135578820c88.14.2026.12.01.09.17.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 09:17:17 -0800 (PST)
Message-ID: <74513207-f095-456b-80be-60be62f6477c@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 22:47:10 +0530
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
Subject: Re: [PATCH v15 2/2] clk: qcom: Add LPASS VA CSR heartbeat pulse clock
To: sarath.ganapathiraju@oss.qualcomm.com, andersson@kernel.org,
        abelvesa@kernel.org, sboyd@kernel.org, bmasney+clk@redhat.com,
        jbrunet+clk@baylibre.com, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, srinivas.kandagatla@oss.qualcomm.com
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261130-master-v15-0-274a1526c9d8@oss.qualcomm.com>
 <20261130-master-v15-2-274a1526c9d8@oss.qualcomm.com>
Content-Language: en-US
From: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
In-Reply-To: <20261130-master-v15-2-274a1526c9d8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Dcs4MRHR8Co0DNOoi-yxnbmfP9uwYIF7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2OCBTYWx0ZWRfXzt4GuMyNVhqT
 7LXCuWq8jDsQkGFQL7fzli2GVmV29fbRuj6tCvHlT4aINRnIPGmSW6/ZER72m5uBVHPAafKarh7
 +k7xEo+jHF0MB2B8x0md4Xs5dlNsUgoLVaMyZd8v7E1nxnaqGHLMImm54sxwOOT2WMuuY2AGXQx
 wCgueb67DVDrkmYe2GsW+p+z4LR649CJq5lNT87Cx5Qa35DZgHm8Qk34Sa4o7yZc65OqjQ+tkyc
 u2F5zv9KyiktNl6oR1D6CZmujQ2/7bi+phQTKL7ttnU1RuYjbaMJG8b7PNn4uNH4XfZlfUCQFPS
 lzdAELQ6QHxAJmJq3Uo5RM/lEj7t79vtayKLogksuP1Y/QUaGfRUlYhTwnyJ06s7WHRBtOrYn0f
 1OAgqtSdTnWfHU09Rd/JLd1aQ0TWGDzp+xIHgbF10Rsd3sXuPUmvwoRQkfIHhsNuAUxxswSCgIz
 ySWtkRz/boqb7cebTIg==
X-Proofpoint-ORIG-GUID: Dcs4MRHR8Co0DNOoi-yxnbmfP9uwYIF7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2OCBTYWx0ZWRfXwQ7Y/+tyO1xI
 h6unIinyVyJf4uNIz2gwgcZDDF//NeMpWn0AIGqBCVdC5EPER0TWtGGbcGMWNb7pV3IHAL7Ozil
 YWJcAwnkdUV3f9Ihd7DRchi3Vf1FD88=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0f011e cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=qcU+i4YklDz4WcptnmC1vg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=3hkW7dRwJiOPY5t7F6UA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010068


On 11/30/2026 9:04 PM, Sarath Ganapathiraju via B4 Relay wrote:
> From: Sarath Ganapathiraju <sarath.ganapathiraju@oss.qualcomm.com>
>
> The HeartBeat Pulse, also known as RateGen Pulse, synchronizes the
> start of DMAs and Codec Interfaces for the audio usecases and can
> serve as a periodic wakeup source for the DSP.
>
> Add the LPASS VA CSR driver that models the rate generator as a clock
> provider so consumers can enable and disable it through the common
> clock framework.
>
> Attach the DT vote clocks to runtime PM and program the rate generator
> counter and delay registers from runtime resume after the votes are
> enabled. This restores the state if the LPASS register context is lost
> across runtime suspend.
>
> Rely on the clock core provider runtime PM handling around clock
> prepare and unprepare to keep the votes active for regmap gate
> accesses. Use the same runtime suspend and resume callbacks for
> system sleep so the vote clocks are enabled before restoring the
> rate generator after suspend. Track the heartbeat gate state in the
> clock callbacks and restore LPASS_RATE_GEN_CTRL on resume when the
> clock was enabled before the LPASS register context was lost.
>
> Signed-off-by: Sarath Ganapathiraju <sarath.ganapathiraju@oss.qualcomm.com>
> ---


Tested on Hawi/Maili platforms for WCD headset Playback Usecase.

Reviewed-by: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
Tested-by: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>

Thanks,
Prasad


