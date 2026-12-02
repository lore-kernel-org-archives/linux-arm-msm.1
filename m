Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796202337;
	b=KOrG/kdrJkBHLQ4l3rO70JB2IAr2tAToiF8uynF9vZVYE+ACUBbjXB4vmiUc8A1TIFmQ
	 o8ef+52U7ILKjjJMOGjiLxqWBfvu1umCLF/sQ++pZ6rIl2jtsdtqr9HZR6R9zZiBBY/l7
	 e15Dgrzb6DcRnry3aov7rIOZI0LuBvz/luDaRvlAIsKas+ncNMmPVHJynwS/+r25G5hHq
	 Qrhbq6Qa9wuq/+LZzFw/XVve9jdD+fRa5NdZhvJB/I5zsQKtAqnLJfMJA45dpBr22qj7w
	 nQADbtZ8ydJRIKh9oNQMhGJ/ezPEgLe8h5jYsyO32EjjOyEFX4x2YhJdwbtL5DugQuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796202337;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=frLM1lnFtp0S6jYFX4bdMpUokD2HDGoj1VtjbC9y3Cc=;
	b=e1MsiGEmIQFxeFEWDQ8QyFQwHDbvLy2AWHOobsiD0KzahEg4qgtIUDZynTe8C+ksp3pO
	 Pnr0WuRm5xMYJ3gbZ9tWivQS3ziSSxDQLsz+alJe+gcF/aQa42BPHxWLWJiGeOIpn62jW
	 TXSbJdMdyxrxr+Me037K99YQp9J8fkkA/qM3sCvCb/+J8+yF6QMEDZ6N2xRsaZemBHBib
	 8txU3d0UPnPU2ezeT+xuVkyFoBqxg2vcKHrNvCZJm045PeFGU/qKNh0mZDl3jqOar1rM4
	 W14y/8plws/F/1k7XSPRX5BMmaOiao0/nnHyJkJYifGB3DDr+Q8zptkE5wFGRz87BmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pe3B7ue9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YlxkXrc8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CAB8606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 09:05:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CAB8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pe3B7ue9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YlxkXrc8
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pGP03829953
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 09:05:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	frLM1lnFtp0S6jYFX4bdMpUokD2HDGoj1VtjbC9y3Cc=; b=pe3B7ue9HoWAyHkK
	Zb8xAiPQ04kYUSbPDdIHRqB9h5CRsUAUlFI/P4Z30RARSI61uih16/YZ1x2kkfBb
	HO04a8FQ0CAjoOPzq+b59dZKXnSXFSjta6wnNmKmnMHiSa5+fLROx3raO75ZH7xK
	RKkcyo8cg4tdVsW62nx931pI6s9BQaCF6YHLAJ1sEm5SsAgTzlbkgEGD9f2svz+2
	B3+sMfIeRVqhLszLTcEMtfcbf8L7Q5Aj0fZmZSteKtQUPY4bpr65pjQv5uREGlGi
	kurFOCtSJkkVfD6QacUAiC3J3QMl4afQvdZRfZSX9Fz598UuWYbNs2N3K9SqU3dT
	iV6Lug==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m9jpmx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 09:05:35 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-530cd3dff25so29258001cf.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 01:05:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796202335; x=1796807135; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=frLM1lnFtp0S6jYFX4bdMpUokD2HDGoj1VtjbC9y3Cc=;
        b=YlxkXrc83gdq5UVjzVi/slf/OfgoZxEV+E+JQcaXuL5sXXjhA0L2CcgcS2pc0qsc2Y
         XETnJtQ9qGtEYyD9D4W8D3ifJ9zMD3ILWbBdcjsbi5uEb/cXiTkJuSpwpcuctsZOk4e3
         zVTjpSaenoAzt8mk5l7XpldsyVdPmSL97zAgtwT0UpjWTN6a8NPLt/F1drzdfZ8b/lE1
         k2zIM7jnk8dRlsS+vp35eW3B5Ht2tnzDkkYksTbXPRkqf+XkkQDJnpMClEmSRtZ/NqcU
         BZRt5dWoi22NrRCx2p1YEwK4TyNC8JdcLq254Dg7/HSDUtB0sXqLnQpErKJYWMVxrbMD
         ykQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796202335; x=1796807135;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=frLM1lnFtp0S6jYFX4bdMpUokD2HDGoj1VtjbC9y3Cc=;
        b=gR4FS87jv3dsFHY6WyULMbpXRq4k0wgXOhTO22Jq//U4lQuUd0kamUjfDbs0vELIVB
         ZDFl1YR+09ky0gKMoo9eOTYmHt93A3Yp4o+/A0ziHNbiZi75u4wCJGVBempymMo1wQgw
         zglBMKTfo3SKr7OZ5ZbDY9SESZBNAQPJ2YfcDxtQxmTCLcqL7gxWOSbYLwpf4AIgKGQE
         61iwURoqV+vjVDFWPgv4bmnup+1+2mkA3mXZYNc5LiE1WrlSE1VB6bzixzvchBRsiZl+
         Vy+OhGrCArZvfznbfzfAPn96XrmWSQ6OZeJwYQaXQ6niW7WCkBqXkGloQeq00hyGBkf1
         dK+Q==
X-Forwarded-Encrypted: i=1; AL+hErEg3xdgpfMAbsajn/HGPtNC54fIPY3UKv2LFYNjz5XBaYKvJpXNr3qoP1X2ICnB8nlNi65Bsz8UQONu+4Q5@vger.kernel.org
X-Gm-Message-State: APuU4Z92Es1Kt9gXOPmZyRMKlEswEkBeCCbw8ACvRfE+8Wf2e1zAqGFh
	a2Hx/P2OCxt4B9uJyNtO3lt5UIZ1UvxANze0KhS9DhRNlCPWS6OBuk+B++aZo0aInFDFLYUtBR5
	11/GqoErPil2hcp/+TnW4qnQn/fqZmjhEuWCc6ICP7t4x+BGThYRSnjIRiR37UGpwwv8b
X-Gm-Gg: AZFdTZecIT4ejYB3rVlJiYHaexa3IxYm6luyKXWq6ff0mqsvc+KRcfi4bIOby91xKVs
	6WQXhWQBFz1bUyX6Ite7v9TJEo495fp6tebQEVBMX+IA74eHaX43gvg+MzUtOS6Q+shPDaOciWV
	fVLDrQ+WANJRxzRbmKc37BGfm56j61wIVcv151K3KXWqKQY+Cz/Er9EZRSGeK9vhTcieV3sN0tn
	Mw+YwVaEz2MWs0OMCnxZ/Pd50ngSvoL9/qVSYhv8djtFELM08ZLhJlYVakrbXF9wv7dxdB0Rojn
	YLQWxi3njJXKq8C3p8y9xMDljZbvH3HGKr/T3hZCrkjUQOe9rkNv2gAV2aNpyCLV1VHW5Ws5iD7
	1hnKtXGJHkTm4X/wYuYyKjnAPPKz63H7fPBEyJ2xY3AEuwX/hIft2j1kH2qtJgUTxMSL9Ug==
X-Received: by 2002:ac8:6ec1:0:b0:55d:3b63:28b6 with SMTP id d75a77b69052e-55d768c9f37mr748804631cf.2.1796202334717;
        Wed, 02 Dec 2026 01:05:34 -0800 (PST)
X-Received: by 2002:ac8:6ec1:0:b0:55d:3b63:28b6 with SMTP id d75a77b69052e-55d768c9f37mr748804001cf.2.1796202333988;
        Wed, 02 Dec 2026 01:05:33 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afe01a0sm1332200466b.68.2026.12.02.01.05.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 01:05:33 -0800 (PST)
Message-ID: <3cc43dcf-eeab-4daf-b15b-55f0f9ec3022@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 10:05:30 +0100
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
Subject: Re: [PATCH 6/6] ASoC: codecs: wsa881x: Disable runtime PM on unbind
To: arina.kharlamova@mbzuai.ac.ae, David Rhodes <david.rhodes@cirrus.com>,
        Richard Fitzgerald <rf@opensource.cirrus.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Charles Keepax <ckeepax@opensource.cirrus.com>,
        Zhang Yi <zhangyi@everest-semi.com>,
        Oder Chiou <oder_chiou@realtek.com>,
        ChiYuan Huang <cy_huang@richtek.com>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: linux-sound@vger.kernel.org, patches@opensource.cirrus.com,
        linux-arm-msm@vger.kernel.org
References: <20261201-s2p-asoc-rpm-v1-0-477189293ad4@mbzuai.ac.ae>
 <20261201-s2p-asoc-rpm-v1-6-477189293ad4@mbzuai.ac.ae>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-s2p-asoc-rpm-v1-6-477189293ad4@mbzuai.ac.ae>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: _ZYv_oMTpGc5A6_6LOOki00lWl3GtfFj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNSBTYWx0ZWRfX3dwRkl2U6VGi
 Shcz61kSv9FuB3WK7oA9vw7q54Mkm0ZJdnlxQ6cCRgDyJ6LA4A+Y7fBR+4LRnUuy7VV6/NBvb6W
 PFhSHVJTTiJLdgliv5rD5xwIh37t9O4=
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b0fdf5f cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=E2AErkAvhsGc34OyyFcA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: _ZYv_oMTpGc5A6_6LOOki00lWl3GtfFj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNSBTYWx0ZWRfX0LIC/8nI7uDj
 6As1Ea5ZexxLMOc/sOU72x3MswYltGqY8XV0ldfDgAiGrnjicvpuSljku6x1sOS3H50x5+gqW/H
 Wen5lt2a97Fk5kxEacqKeXEfqJn4pTOJOfwQAGf1WP9TqwX4hVacKMOolffYrVsYeFj01SKUao2
 HUM5BPG/aOiDn0DwrCrw2zSz6HeaSjdbbr2NWjnHZAx39K0MDkne9FbuznMBQvSLn8RvDJWhN98
 lp9+AB47OfHnUcMS+4Yckkf/Heqap95yTn3ylevbMaQiBehX2+YGsSEG6HC9Kz1qVWv+HqrBV0c
 OVTzWWmNd7ZrINfhhCVt4mswT6lMMSqIyNzU9yGZXIja4JgF7gwu4PvJVqabjATKQq+fGdreIWG
 LkNK2FZ1xeiIa+ShBcI/+hXJi0AU/mYs2K+T445RoEpHv1WTMnxBlD2YP5VYN/J2P6km/ztGi27
 WPMJlyBXi3yTio2Z8/A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0
 malwarescore=0 priorityscore=1501 suspectscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020035

On 12/1/26 8:07 PM, Arina Kharlamova via B4 Relay wrote:
> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> 
> wsa881x_probe() enables runtime PM, but the driver has no remove
> callback and nothing disables it on unbind or when
> devm_snd_soc_register_component() fails. Runtime PM stays enabled on
> the SoundWire device and the next probe prints "Unbalanced
> pm_runtime_enable!".
> 
> Use devm_pm_runtime_enable(), as wsa883x and wsa884x do. Runtime PM is
> then disabled after the component is unregistered and before the
> regmap and the powerdown GPIO used by wsa881x_runtime_suspend() are
> released.
> 
> Fixes: 8dd552458361 ("ASoC: codecs: wsa881x: add runtime pm support")
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
