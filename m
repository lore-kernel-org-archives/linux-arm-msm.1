Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201467;
	b=3y8yUYU/c6WFCy8fzOJmBBdaPSFtKYtQEyrU+s8wWwo8uMtnayFmBI3qdOY/IZUp9ebX
	 SJb+JDLJEUrMBF2YCgHobAku1O9M5QjryiIh1EEZ4TElG4JIfAFfb99/VIqojiny9xayD
	 nh91ItjSU/CQOTJZxHhyWdxGCHPjsSCjnugln441tR9hQ9ZbfVEP8P/EDShQuC73/mgqW
	 bjFg+cTkXp8PhLibga3PB6N+FdLRn1Eh0Ol7QZVCXPHj+EDL4U+jXov9jZHcsSbQHySEV
	 8GoYgEI0BRX4cDZ8YnbuE3zVLw3h1HcUtNrZRBOScKtkquuZpBwoKMY43NSdJXpTZ+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201467;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RYVc/QTn5j9d3J9t72Bmdmpo12FjqXH6V+FPfONESFY=;
	b=JHwQaHS0pAW+Ei64pMG7bvhL+zCx6nUbnmA+EQ6cWxGFPJOgaKVwkyn5FsTaCAZaOeMN
	 Ew2b4Rs1Z6oqc14foQBDuXUbUevg9Gvusfn9Q0eNWd6qEl0vRJi7Isaj4poo5jtpYFRvo
	 SWGcZNJqwWdhas8gQCR0pHqcLCpWtSfa/xeOwc0yZPUTiDop2weXddkJE/D+F7TAvrLb5
	 MtF1hXV7DhEcKmG51EeaU4S6vfshinnnyWq5Bu7Xl+CehDVaA43OzJvYoOsg0FXKhVCHg
	 VWNN+6PiRgx2Fhn8t6bXUVllbh0xwttpFVsMBuiKi/TwNdJCB8xLtGyYWM9adx2hprQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mUZdJ1Ve;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZxVjVSkN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6856D606A33B
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 08:50:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6856D606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mUZdJ1Ve;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZxVjVSkN
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pKF33193146
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 08:50:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RYVc/QTn5j9d3J9t72Bmdmpo12FjqXH6V+FPfONESFY=; b=mUZdJ1VeUsIGpeZh
	m6TTWoh2XuRpKf62kbEObgWIEWEeun2PbnOEGW3WHvx6p7pY8wLYu30C9wPzZAN2
	EC+lZzHTF552bB5KwEzjPDEdOHW60xOeKZHtEIe/mbBRpCKDjHd3sk+YdspHCEQu
	4+0aaYCtOoVX4xw99+AiXM2hCHbN3HBHYtNjPFE3WzIReTB9ZBu0hT+lNFBwyzEk
	9QGi/EpdmtJVk7yeqwfvIXUUqQ7xQGaRveTswg0ODm8f638w48hUQvCX6vSsAXO5
	n/JeVFiPXhxvpuU5Li8UXBVIjMJR8eEoVZMyQjsD3kTV8EzOdi5YWuYIycySB9Yh
	ZuCwlw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m92pha-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 08:50:57 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949b0d322fcso486667185a.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 00:50:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796201457; x=1796806257; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RYVc/QTn5j9d3J9t72Bmdmpo12FjqXH6V+FPfONESFY=;
        b=ZxVjVSkNpUSDB7oi5O9i/w+YJDMCe+klT7qhq/igb/qcgqsz+6Wj65Fnhz7Bo7MpHj
         VmYx4DIiDoN0qsoMBLw6Ayh/NuG2tVmJkydT7+G3yNoPng63HGN/KDBKkjT/FLxUnmmJ
         uyOfeKDUgF4L5milIpprsIZ7158l8B8qiJKQfleBmBYZRoERKlzF7KhzTDN9+O7mZiHW
         dlPpwakeu4ZDcylyiCab40uXtkZQ5347DejMXNvMsxca/S9B2IAiAqqau+uKr7uNduDL
         Ao49+S7xmR9l2mkjhp13KHHFqquj0nDPw+ig9WmHr9n4nk0jSTaFCXuoDcaGKa4YJA5Z
         FfUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796201457; x=1796806257;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RYVc/QTn5j9d3J9t72Bmdmpo12FjqXH6V+FPfONESFY=;
        b=oxApdAjmjwHANpVr8hKQz2aAeX+2G2gUgXbrdDVWeWYmj4MaU7X3KQmMP415LnVy2K
         pbokOy45pRQoc04r8I7+xmIp+BXEDMpMKbXiqoGXAutyCh5N6+DKgRFZaWKiGrE7PT6u
         b6FHjZZ/4HKc9Rs2+URtNewSC92YVuM3EPnRLcFmq+ekOMV2c3xjXt1kzr+HT5Oe1uUF
         rrYjAa5mA3fCm3V3C66OEG99kV19x3JwC3QK/OfVobPitdD3jaRvnbMi2JHuwqstQE0d
         /dprkNfzAppOmCz7DTG4uljxN2kS+w8la7ZyXZd88yi8bc1nD20Ncncxapnz1170/SJ1
         0Kkw==
X-Forwarded-Encrypted: i=1; AL+hErHgjIFTCLydDQHOoP7rnm6ZA/Ye5illTNGA7F12PmgjZOOCzxip3SBM41aFM2jqGNkiW6Gl2T+tipVcZ9PS@vger.kernel.org
X-Gm-Message-State: APuU4Z9/JNti2itBNE5SJzLpja+gnPUEuSY9kdcbwZ8lw2pZXZNk8Qxl
	3lmHKKrYfw9jUHTspLmLWyqFWLXomd4w0Keo3jdrSgF6Dwtmk/nh/yoUxEVD6hG2U2auugJZeMk
	sAEal1/9hZ8p0h5DEAy5Jq64i9be7rx7m5UBLNbdgUj8EZ3gVI7jgEXwYTtrFhaxF4Wxi
X-Gm-Gg: AZFdTZe2D3mlqro9+89N/dphdNquMysMsks7WXIDRcRtP+pYGUIFtalNgycq1IysNBH
	sQ5EcZ+iNJQQX9vFHa5ZD6bmKy7/KxeSPhk7/CA0pCpTSSx5IbmGE/6nD6bsqgmVK2w4fnkN+WE
	R/nZwA1ZEzuBn1WSBcaab1DWVYb6+i8eFz1TQuP9c1v9aZFsEyDK6+xk5V3ydDTwVtoM76rG4X/
	BZByKYkx8/GHQJeyF8+ZY2d+neQNB7pL0WaIgrtQzDeU2MpD9tFe4BYj31nTVzy0cv5dinKT8Ek
	E90EBT8S+etzt/cLD2ohtuUhQ6RFxAae4HwXkLoW176RjPcKM5NEpbIn+JxGJQDVUa0On92SVgx
	B4AHRne+rTY4FN6UVXUwjFJZ2PjRPpadSuYN8dHvg5aFsQsdbK8aD+ReO3w0/zk3TKkfeZT7X0L
	Kq
X-Received: by 2002:a05:620a:2996:b0:949:74d8:4719 with SMTP id af79cd13be357-949ba9b802cmr7251685885a.44.1796201456560;
        Wed, 02 Dec 2026 00:50:56 -0800 (PST)
X-Received: by 2002:a05:620a:2996:b0:949:74d8:4719 with SMTP id af79cd13be357-949ba9b802cmr7251682885a.44.1796201456026;
        Wed, 02 Dec 2026 00:50:56 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id a640c23a62f3a-c513afc2d97sm1308438066b.59.2026.12.02.00.50.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 00:50:55 -0800 (PST)
Message-ID: <7b3b306d-ca17-46db-8871-94df0c6a7509@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 08:50:54 +0000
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
Subject: Re: [PATCH] dt-bindings: sound: qcom,sm8250: document widgets
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>, srini@kernel.org,
        broonie@kernel.org, lgirdwood@gmail.com
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261202003154.1321334-1-xiaqinghuan@mail.ustc.edu.cn>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261202003154.1321334-1-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNSBTYWx0ZWRfX/aseAw1lwKE/
 h7veK31c0z2iUpP3exltRcch2ErvJFYOvgOv4aLfHPzQyjppGb0p4nK6AwEcUMUMyTDZiQfvkhj
 +AKtPLbGbWcl0P+7gpvTObNIvoTSm4RUl0CP9GzRDW4NmDWWdy9Lu5vv5l+tuCyRd+Iv618bh4R
 3d40s9TzRQpVnSYLu8ZTvjqy+vyeYJ/i5C7Sk124L1McpId9I7Pum/fXmK/RMZ3Ac3j9fDFw2HT
 iqAcDJxMtIekRfOpMaIBFksbTPMpx0qgJMXnA8rUk5eGSYxJrD60rHYCFLedUTf09ppmbsCWX/O
 OWDDmMesVFiiqpUJldfWSuwKR9+TO+qeHLp5eJrwy8VrSR4/Ryevinwq9iryYqH+s/H3/Ks5hPq
 4SZ6A0WJTW2BijovhHA6sV1uOzcq+R8eF4IMtRCb1orLmNRA7BLSBUkmvrp655wBLrn/sRWzCkY
 ME/F2FVJVweXTRNNGlg==
X-Authority-Analysis: v=2.4 cv=S/ZMU4sP c=1 sm=1 tr=0 ts=6b0fdbf1 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=a1HO_uCtGI5yBehsEcAA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNSBTYWx0ZWRfX+uWyV2sIsamg
 PqT2KJMNa8h8clgOqvzUWkVpLViLBwLHfi99s6jPn24cH5wH6cpytOmZDj+eFh88K+yTTHpEtwT
 SxXWkLNbYorxLuXzx/UhiNlJW7EC4x0=
X-Proofpoint-ORIG-GUID: K4ib-jFIr-5YVH-8XuKSO0JxEqnh1IgG
X-Proofpoint-GUID: K4ib-jFIr-5YVH-8XuKSO0JxEqnh1IgG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 bulkscore=0 spamscore=0 malwarescore=0 phishscore=0 clxscore=1015
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020035

On 12/2/26 12:31 AM, Qianhui Xu wrote:
> The Qualcomm sound card common parser (sound/soc/qcom/common.c:198)
> reads the "widgets" property via snd_soc_of_parse_audio_simple_widgets(),
> and qcom,apq8016-sbc-sndcard.yaml already documents the same property
> with the same wording.  The qcom,sm8250 binding (which also covers
> sc7280/sm8450/sm8650/sm8750 sndcards) never gained it, so sound cards
> that declare widgets fail dtbs_check with "'widgets' does not match any
> of the regexes: '.*-dai-link$', '^pinctrl-[0-9]+$'".
> 
> Document the property with the non-unique string array type, mirroring
> the qcom,apq8016-sbc-sndcard.yaml declaration.  No DT or driver change.

Thanks for the patch,

I guess you should have also audited the device trees aswell, because
none of SoCs that are part of this binding actually use such property.


NAK from my side on this bindings change, Unless there is usecase that
needs this property.

pl note that common.c is file that get used on all Qualcomm SoC's.

thanks,
Srini


> The patch has no dependency on any other change, so it is sent alone.
> 
> Found while auditing a qcom,sm8750-sndcard board.
> 
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---
> *** AI-assistance disclosure ***
> This patch was prepared with the help of an LLM coding assistant.  The
> author reviewed every line, checked every quoted claim against the tree,
> and ran the gates recorded in the send report; the design decisions and
> any errors are the author's.
> 
> diff --git a/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml b/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
> index 1536fcd96..1745a8844 100644
> --- a/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
> +++ b/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
> @@ -73,6 +73,10 @@ properties:
>      $ref: /schemas/types.yaml#/definitions/string
>      description: User visible long sound card name
>  
> +  widgets:
> +    description: User specified audio sound widgets.
> +    $ref: /schemas/types.yaml#/definitions/non-unique-string-array
> +
>  patternProperties:
>    ".*-dai-link$":
>      description:

