Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300873;
	b=laPoZZTJi/TbHm/Xb7ZvLT6b4WTijcjzxrfw2yNVd7JlTygJe6WUUVfO6tpiAOj0txxN
	 EK+jVlhgplqcU+2LEtRlTpNvfMikFS0M3K58Ml/+R/gosc5SaKtHCpuIWwW3NtZlS6czA
	 5Nzlq9hEpG9evLatAeCfqLf5I9M1tghr99qEqyisKS6PkA+R7JYMMsdEsDcl40wxW6K20
	 /RNQb2cssj10kwKDwFYdlhVhmrT6J4M1WynjeYIN2TvR3/pZnNsdKsau46LO55HANvjSe
	 puEQUmbwd/iItGXmAcGwgtIhiTiDN8VmIG0eQNbeYk8Iy6a86KolNcr9ljDUZyEGHxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300873;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yQT0v5Bvh/JquWbDt5Wj1e3wd/BhZvAkzpBC+RY7lW0=;
	b=H+rvsbgR+GKnMVA2mU8WezPTTtgyrHiCvMwWvuOOs10xawuc/yKv8U/K6gYHvDOKi3FU
	 6sXu7GV6IyrLr1ekc/C9yXAuTu9nyXLf63AGEp2ugngY8fXCcg97XmYUJ8oX9fsnpmYWN
	 kQNEwv16EkgRXG74rjd4Mw/xreR86zhhroZpL5Rz50DZY7XHSkLoyWKHXEVvFduBZvgcY
	 zjq2yDOylMmYLzA6iuTpP+U6YL0bVGIy4QcyNq8y3EWHphQ7ErsmtsdRZYQEe2Xn7pv5I
	 c5qssG3OCEjo/cviAeIX2kzg3tTAFBAhDElXyx+v3WLbscUhtB/MkVi0muINckDuSuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="T/MtCr0l";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RP6Lpt8D;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3934606A332
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 12:27:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3934606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T/MtCr0l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RP6Lpt8D
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AG6P01873624
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 12:27:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yQT0v5Bvh/JquWbDt5Wj1e3wd/BhZvAkzpBC+RY7lW0=; b=T/MtCr0lDWZvhP/P
	ELwaAquomcfeWRqaXdebPubhqKS8gN/zB1SFj8zyAjxrlWSCqnO/vHi4ml5oy9Na
	pQjMjDNssdcDQMg348+FLfAgRIW7UUGIKnkF9HkdfDPOa0NPLhogf4DpZkOr+Trb
	6AEVSARAOyMmMbmiwFSE+A9cUSrLk8NStdBR3nLc/8DwZe2c6ZqaC0liBXRjPCXI
	tAjpdaZtdA920fW49YDDopaYAGPeDp0Np/lPz/y0tYrG+5u4E4s3kzROwdZmjeHG
	QIYeqQq5ZU7fv8TpZGTjOn1H41+LGYMxmET8Wq2UHe7yIwyo5LdVtXCq7l22dJLe
	69VEaw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f29e9d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 12:27:51 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d3ad11f50so21682061cf.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 04:27:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796300871; x=1796905671; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yQT0v5Bvh/JquWbDt5Wj1e3wd/BhZvAkzpBC+RY7lW0=;
        b=RP6Lpt8D+2Z7450hF27YHO2AenBjQ1dXM1mJ1nNHVEtMHePPk7/UAUbpR3cmCH9TZH
         PHYuGtdKPy6OSULsmio9YMbHWP5ezFKsETg3HEo6AmrLf7rl6lih+xnbCvtEzoZpe5Do
         Tyt+hLcW3H+7aqDLOL+BVZ7Md7ww8HuKD2nw/xMVl5mM4odskSjR+hyiX2ieB5wFFINw
         3hl4hrckEbuxokdP3yH11y70+qvMWdE8FVDz+GyHbWHNuN2GCRdLqWKCgXi3RVnxxxwf
         0bBng+a+NVxAAaHxZUuHzt/0negSxakq1fJpdGBrEwu1SMLLUt/TdPDHyOnVtwvcwISp
         LUvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300871; x=1796905671;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yQT0v5Bvh/JquWbDt5Wj1e3wd/BhZvAkzpBC+RY7lW0=;
        b=vxRm4ey9eSrt37K8lg055vpxN63OEVcBxdmZlVefw+4K8RAvv+uP0pGqG42Itbqjpf
         fcVQ6A0v0yfWDukVdMHf2k8zZa9c1BuLrrDa/5RxAJmDXZvn9OKlwnpKqKMGIvHLjvO2
         Spcm5pqbyzT0WQZiksyWGCMiqofjZlTFRWODd3P/5Ofptrfycj/JvOoVl7X50amxcUMe
         FRxgl+ZLgb24xfr1OT5Nos/9gRi2m3IrB3yhNIrCNbFWEFvrP4dVL+3uYgpY8hEG8Mm9
         aY6HcDCRctUMs7+uFhxKdCKADUejVPQFjdjbGB78z7iansB7SdJNgwql8jJWPBMB5qE4
         E2gw==
X-Gm-Message-State: APuU4Z/U91jV7g19mIGwTHciOC1BhubJdmtvm2/1mJB4XC2YAdt/LNZE
	+PX8z0cebReFnbAZ/8nNXon44JiCtQTqopHbP7PIilstgCoyENW7smdjM3ygKls9/p07JHSbAux
	nmeuFUBxdjraCu84N3QWRSbuqvYlB+CqMDroYL/iJgFOYBciJx72lXNyrvl1Dhl/VimBm
X-Gm-Gg: AZFdTZf/6R+1iKo5qdOZIPsKhsr63s9HKotvRfcObeI2PYgFi4pjl83eX+zbBFe5t4d
	AY9iM9nDaGKynLuPtY6uWIVBNCo6gRHPJKTtX07w6f/Is7qDAzfDx5idW3kjO2hddWrXYSvLH2C
	TVt4VNvwWLc+xulVZGRABWyTwF7AA1zuO3BmfCBfhCmdQ8fv15SbgV//CnzpIiO8WQInLLy6S6l
	AfM/5eDtxNLwO1vvYUZCfmqUCj3eNXR4lZ8YzTpTQ9V8z2vSrWxwZcPKqs7o6cwz6UOTWxUX4xc
	6plz+5d49RRjXITB1bkGd5HkroN5HEbyJDJPfo4B/eSxD+ffGoKBYG7lYaLlgKVFmNx7YDlplKv
	Qy3fJ12zQ7aeo0Jf4pN9bvINvbbl8HoaM0SQ37OOZ5yeysA0+huaIOr8ZXrOs4OIe1Nh0tQ==
X-Received: by 2002:ac8:664b:0:b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55e2a65ae99mr22663061cf.0.1796300870898;
        Thu, 03 Dec 2026 04:27:50 -0800 (PST)
X-Received: by 2002:ac8:664b:0:b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55e2a65ae99mr22662541cf.0.1796300870413;
        Thu, 03 Dec 2026 04:27:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afe85fdsm1481742366b.69.2026.12.03.04.27.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:27:49 -0800 (PST)
Message-ID: <5826e50d-d1ce-486f-a3ea-9310ea660b4e@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:27:46 +0100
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
Subject: Re: [PATCH v3 3/3] arm64: dts: qcom: add Monaco Draco EVK board
To: Faruque Ansari <faruque.ansari@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Vishnu Saini <vishnu.saini@oss.qualcomm.com>,
        Khalid Faisal Ansari <khalid.ansari@oss.qualcomm.com>,
        Dipa Mantre <dipa.mantre@oss.qualcomm.com>,
        Sravani Tella <tella@hu-tella-hyd.qualcomm.com>,
        Monish Chunara <monish.chunara@oss.qualcomm.com>,
        Ajinkya Inchure <ainchure@qti.qualcomm.com>,
        Karthik S <karthik.s@oss.qualcomm.com>
References: <20261126-monaco-draco-v3-0-0b603afa1328@oss.qualcomm.com>
 <20261126-monaco-draco-v3-3-0b603afa1328@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126-monaco-draco-v3-3-0b603afa1328@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX1/i7YngPWtch
 GrqoguTCy6PRSbuWvHv7u1xrRIAfmtdRu3AywTTHm2nVHpnh3v+bERF3n06lxHeFU19RqtXVxJl
 rU4ZFMBTVpHYmZR38SdbgOG+BlFQ4BROLWjrHjbNKg5bX/uJVFt9NTeIfOZrkqmvxjWWesY2Ab7
 BV6ZZCTFjS9X7QBm0G9on/s3TBcJzgz14Zd1qVFbL/r4kine3LfAzbHtGFzCtV3uK44c4htyim9
 WgMoiTL24XkcgoxCz67Tyo0qLMZhR7YX/qub40igsWd8C+BwkGqqz3/zfPr3OKLpdfHGonmoMoM
 rAz9cTqJ1jMlPvHEsDMBo/MVOtw8/BPhx3hiDyu8LGUZ0Sr551uNDN9RdjO9KGRVjwYZLoSA63V
 dXOst52IREEm0HZOMUTpJP5h2J2cFUIx9ImyXl+4Obo4gGUFm8pl9LNTdEO1gs+sOzXocwYuwnx
 UCHjeElENsejAKwmsrw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfXyUr/4Yt8GcQG
 Sm4csN5ZA/NpsUQSSX/9nViHlbkvhDeA+WVlYj1gM8QCbuKjeKFEudMppvMu+qD3weE5tDTT2+n
 9SJ5zNKWnptpbbA2+yNmG/N3f8J0g1U=
X-Proofpoint-ORIG-GUID: mxIYxQuPm4r3sZTWkAMZ3gIgbkeiOZkb
X-Proofpoint-GUID: mxIYxQuPm4r3sZTWkAMZ3gIgbkeiOZkb
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b116047 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VZd8OULZ2DkZCbrbEmwA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030049

On 11/26/26 11:34 AM, Faruque Ansari wrote:
> The Monaco Draco EVK pairs the Monaco Draco AC SoM with the Draco
> carrier board. Add its device tree, describing the board-specific
> peripherals layered on top of the SoM:

[...]

> +	sound {
> +		compatible = "qcom,qcs8300-draco-sndcard";
> +		model = "MONACO_DRACO_EVK";
> +		pinctrl-names = "default";
> +		pinctrl-0 = <&mi2s_mclk_a>, <&mi2s2_data0>, <&mi2s2_data1>,
> +			    <&mi2s2_sck>, <&mi2s2_ws>;

property-n
property-names

in this order, file-wide, please

[...]

> +	expander3: gpio@23 {
> +		compatible = "kinetic,kts1622", "ti,tcal6416";
> +		reg = <0x23>;
> +		#gpio-cells = <2>;
> +		gpio-controller;
> +
> +		keye-pwr-en1-hog {
> +			gpio-hog;
> +			gpios = <9 GPIO_ACTIVE_HIGH>;
> +			output-high;
> +			line-name = "keye_pwr_en1";
> +		};

What is happening here?? Why do we need the hogs?

[...]

> +&soc {
> +	lpass_va_macro: codec@33F0000 {
> +		compatible = "qcom,sc7280-lpass-va-macro";
> +		reg = <0 0x33F0000 0 0x1000>;

I am not reviewing this further.

Konrad
