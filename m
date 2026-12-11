Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995772;
	b=jpjBOPqO9fZbq1wZ7wUv9Y6/T4ZXybWmrOxmtPk2/KQvGYqRArYcxIPJcagNoJBqqWXt
	 80z7ErbiphvJ3+Q0DnesWsONNvcZ5cjVfnh70+hYBnBbfTD9aqwSxiKquHcCf98BBnmLK
	 zusmtCTIVCe7WEeACZZEpHbXjCtDYUFAu494a3QG+Y77YpNHmrK8YlAXomHxlZVgAUdFC
	 ybNTM5QztWKfDUfyVI72ml2gcTAWWPhZV4wwhYTWuoV5OZKLG7Twc/xKi4D/XYiDRnT3w
	 3zmAxUVt12aEkM9D/BiFNxjmZ7JBvUgKw8JT4UjmKfCN71Nbu/vUWEGA8ba8Wa9PFtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995772;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9PdUcB6323guI6hInZ9TkHIC6tBZEYInm00o6ss3VPs=;
	b=IeUWnVDF70p0oyqIKkdrJOPa4Uwq4a/ZRRwdwRnQsYvtbKftFkHXd+E4DNSWeFuLZpnY
	 KELYwgRouyYKzaLxgjJeSvZSSmRgREDwA+v2w16Y/ZWo6PcltTqdIF4GT24y1zz3O4LVk
	 woF6XxfB4+XQ08taEF2+2YpCD9JnUMAs3ayRThDvfr+x0dkvUiC33/dWPOfw5ZnCVUerK
	 74kczJ3fTAnvSIY8Xh2bQxZJly5OFMYuegTsGT+M4I8E+Q2HrAiWLq3rExnoJnylDpQdA
	 o/cW5gDn11tzNE6kBNmgRbEk3SIElvZMxejAM1tuvSKPcsAPuQ+7Bsekc+OP1j8TfSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nr+V0LgG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dbceFFAV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D66F606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:29:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D66F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nr+V0LgG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dbceFFAV
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p4O2130732
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:29:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9PdUcB6323guI6hInZ9TkHIC6tBZEYInm00o6ss3VPs=; b=nr+V0LgGmtVoj9yP
	AMOLHreRFr7vNrcGrpaylArFXll7wYv+YBJRlBw1+PYnCKCkGVXqPm01pZ5Qi5mU
	d32CHrlXtMfBRnOCQ8EfLHmwj8J9HTj5Zo7qqoOZokm2xqqCaWCrf4TG67GllXeK
	RYXM8b5YMyIwLj0heTIJNIAeVvVpR9+QCGWxb64vYe1WS9Ny7jZluXikZtrsltGA
	t+cHb3Lz9zoRLyKn5hixh/HjBdNiZhR7fsFik1VapuDlx8cKoiBLqTQZJsbSsz6d
	nJhMKiZHArpFloJyLlhtja3S+wp3Mv3Avs9Py6kD/0zzqrq/3QGpqz5AoAqZuMyC
	h9FQEA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8he7n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:29:30 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53635fe2335so2099251cf.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 05:29:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796995769; x=1797600569; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9PdUcB6323guI6hInZ9TkHIC6tBZEYInm00o6ss3VPs=;
        b=dbceFFAVauEbF+qgA9eMlaNk7jBRKJKshmg9NGZy3WVNoHlIhPaxqsuKjFYXyd+you
         9kX7x8mQDgq7f/tWNi4KS2cVBlTL3D09ksV8iTUyvZQPSvXVnXRwOZZdmBQ8TmggEnVg
         OOkm8UVaJLoIR1c172WGjljfH1tTe4D/GjC7qEZFVW4Ie2tUgu3O+7Jd2P0p2IS2Ad4K
         BlErEaCoKm4NCHx1bgqW29hZMko2+yrxI0qUDtxkONbDJSVtGqzPopa782J16XZisV/H
         pXZ956iEYBN0N3ie8f4LqArAF9OaPc9bhxxEW1g+Uc94JtiYn1bXDe8/leU/R2chL43r
         TZTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796995769; x=1797600569;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9PdUcB6323guI6hInZ9TkHIC6tBZEYInm00o6ss3VPs=;
        b=FbP1nIpHAob2BFyeBMPyMYStUPAyiRVGDrgaP91rC0xMoYjIWvxDg2OCABz+hBOpd5
         Pw5/lgigbHUwpiNvqEF2NWsFs5wdvZ/GAdrPTnHCVVw3Ciart9EiqsxTxCbGi4SrsNcG
         j5BLWajYrd8Sb/uvHx+sCeGPUnB1MrShj0Kv+ZrA8IL3lFZ3JVPauDum9sAt+M8mNKh1
         lJR2Av9odfA0ytDm292rbwDqwEjRMNzsRF+qqjDwUrlDtsNBOD5LB+cYYprfHiDqKkEA
         mEnYf0qHuJKriPHrhcJ7vQxYUTnyd5Qg1M4yniG4OhCtbqhdiKw67ZAP+epWdvGfR/po
         Nykg==
X-Gm-Message-State: APuU4Z/9NJ4ZIeVb2ri31dPZkvqZK06AXIeHpPZWaYqpKGmPY5ynh4bG
	tGeKUMNEdRBfPyOc6kPuzOnCBjeMF+3NfO3cdlsnqtPnsKj8rIPyP3KpE0B5N/xEdFygynZNqfx
	AOD1jQGsEVXGKa5y+Cgia2qzan6zoD9J9wIk1n5B/r4UU7CQvAi4IAiRn1eZ/uERl3A55
X-Gm-Gg: AZFdTZeciHm+o2qu5jOLomKwym9PNO/p0XlkGml/ftgb+lVfRxtWi8D+N8hRw+8f8dM
	0iJT20pm1CAftRmrMYyAVGRiCdd/g+snulqTtYwgMcXB9z1E+RHfOwuIfNBndHj9ayMw4Ovp/v1
	fvSI56ECAljdYMHQTQ4T5/P+VS1gYE6jOKRk55WG+i+MbcrgUYlIfMazSmzZGhzrOtusuW6tyew
	8scWgEUH321Fh5Sw6xMs4t3kxABigu0ozRssWqtLn10owCKgrzIkQ6ebc2UsG/vFTBOxWlx2W89
	dkgl8vLvYqMAeW9tpmlkwGYfRr8HuDZ5NlG//TRhUJzd7bVeOPnR4xbDBgzul+Sl+9Yn/juy6bg
	Omel3Y/2mCjXFY7yZdr/EH8GhaQWpsB083ePQ82wRiwaoKTsVUE/VySZvhkeEgFfH/oTsSjw=
X-Received: by 2002:a05:620a:4eb:b0:949:6e6a:e85c with SMTP id af79cd13be357-94ae6d81285mr376973985a.4.1796995769373;
        Fri, 11 Dec 2026 05:29:29 -0800 (PST)
X-Received: by 2002:a05:620a:4eb:b0:949:6e6a:e85c with SMTP id af79cd13be357-94ae6d81285mr376968785a.4.1796995768767;
        Fri, 11 Dec 2026 05:29:28 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c160943728sm723481a12.22.2026.12.11.05.29.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 05:29:28 -0800 (PST)
Message-ID: <933362ae-7072-4d3c-a1e9-aa171811fde5@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:29:25 +0100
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
Subject: Re: [PATCH v3] arm64: dts: qcom: sm7125-samsung: add fuel gauge
To: Erikas Bitovtas <erikas99876@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org
References: <20261204-sm7125-samsung-fuelgauge-v3-1-af0083219ffd@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261204-sm7125-samsung-fuelgauge-v3-1-af0083219ffd@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MyBTYWx0ZWRfXxZ4LdqczvXx3
 2W8KYZ9jqOtmeVs2U+dGgDTANDxKHbKlQVpquiJ0Ci5rbrtEkffb5BIemtEwnuCFq608YrjDJWq
 +uFYVKVjELgz1TdTxNDL2gLDwTvWc97a9JwQjgCfCnp5kMzEqrl+OWS88aW6Bh4FIkUmDOClqHo
 9DnSeceSc3wM+d2+Vv8+F6k8hewyVEnEvLn4ALJDUJPwFPCChFPNunlH3k8mmPgZDCvs5z39oM0
 1AneppxQ0/CSqgorjTiARPrujNTyUl/RzicihCvyzB84c8K68KZ3jomHoEs6wzYKzIdbU75k0BL
 MpDQEp9IuVQdAbYuVP9qn62gRVXJHgvEANENuGE/4sWX9biDATv9qk4FnGTvEG46bbwpIXgRBlW
 UE881fGySAb39vrVuccLa202yF+6SC3RvsMg5m0qV4B9O6sXxfLthpwHn2+WDfnbsoNdjkVrsgM
 WCDrKYSTS/ZSaLivtJQ==
X-Proofpoint-ORIG-GUID: etLLE0I8bwiiEsH82-3bHdTrnBjfLQ0y
X-Proofpoint-GUID: etLLE0I8bwiiEsH82-3bHdTrnBjfLQ0y
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1bfaba cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=XmiYohXuadbeDBPi9fMA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MyBTYWx0ZWRfX2Q0ZYoLgy6Wr
 bSjh/UXSmEz9cNrBcYpO2w84az0qbODg1yavA8WPH6rBrperDK2bX07UABEkYBfC9sX3qzDZVAn
 YNPliklgN0pxnfIXgILKCmck6uzxl5c=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110053

On 12/4/26 9:21 AM, Erikas Bitovtas wrote:
> Samsung Galaxy A52 and A72 use Silicon Mitus SM5714 interface PMIC,
> which includes a fuel gauge as one of its features. Enable GPI DMA and
> I2C controllers, add battery bindings and enable the interface PMIC fuel
> gauge.
> 
> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
