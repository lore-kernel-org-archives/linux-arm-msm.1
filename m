Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300726;
	b=GBlfTYNVSnOdb9i2h6tmPyQYSZ46Y3GZ+2xNpHTq5Hl5SpRDKZYYe31pPJtr9OUZ45e1
	 s95M0FJr72jxw/9TQUbFqJlgDrBPBiNdPZ1QKnnX1Cb8r7xi4PMnbyNJ86uOn6GRZEMVm
	 Pi1DwTdaNyCx6m3coX0Jg8AkCmj7DNjOE6R0kf8fpV4lJ7jYERoASWn7pDSfTFUs5azxQ
	 /qIqBPUEHQj3POY8CU8CXcKFYPAroFeM+hpDNfhk6QLS+36tmDWZZDmI72NmPg8KRLg2W
	 qbvIaa1bocX9c1r+iBO/C/xlEJuBUZCM5M3D3uJIorDo4lBBUEjpthGsiCzQywNANFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300726;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/oLTqnC8Z641p9ExjLt6Hc/fKKVkK2XTy1eosL8um58=;
	b=pUVghdfO6hBxohj3I0h5XZiMapjVSwKlZje7hTHCaDnJIhdChqxRNY5Mua2ZPMtP0ahS
	 iRpjNKBHB6HT+NijRZETSAaIfDmMUUrykMFmxefearSo9A4bvzYJf6MFKcXMC/tp9+RHE
	 Fvit6ivA/BZa/9oDnlvp4xSiD/f8LEzun+gsiebhtqZidprtOvHsgihK9aomen9WmkkBy
	 aLYIa39LaZ964+ms45W9ZkXyp5x19NdWv6iPth4LOqmHXc+SPZfJh8NqdwYwbt6WXzS0n
	 rGhzZ3ex3v+uVKp5mdIYydBFi+o5xw7d4BNy/7SkwnnHVL7V5UN2Ytp9/buzYQEH31w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cAuNPv41;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hxL1KPHa;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36124606A335
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 12:25:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36124606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cAuNPv41;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hxL1KPHa
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AG1af346128
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 12:25:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/oLTqnC8Z641p9ExjLt6Hc/fKKVkK2XTy1eosL8um58=; b=cAuNPv41xA2zI27S
	2H0BvUa/xCSZ3nSY1J/e0873ocJRRUWPt0yxPpxAbstbaIG4IIxFDiqkZp5B/oJq
	pwOv3g6YzzL2AvZ+GiXDofpipUR6iEEL5YtRLPhNLu223eJP4LSE+sLMwM2q1Psb
	VnLWHn3NXLCS8upB59B4YQUQwIijlwZsQuvhUN1mOMPQxzHIEmYglzVz0OiTi+ba
	g+75o6ZDuFqStrXFh6DtYQ2IOx0rgwc0lLXUC9RXleK43teq9tptGV8bQKqjkAJH
	UF1tO1xkm6B+IcrDS6A37xA7XX3LvQr/CaWS/A9FVtFfRcWrMwOMNOHZJK0bo61K
	IyhwVw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqhmby-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 12:25:25 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d3ad11f50so21675811cf.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 04:25:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796300724; x=1796905524; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/oLTqnC8Z641p9ExjLt6Hc/fKKVkK2XTy1eosL8um58=;
        b=hxL1KPHaQYo/xCoucboZbimO1lYl2B2N62BSATDT9AV01hLhClntjyHXo96OqeJsF9
         t69WbMeDUs6EmntJjz0ua29IvEy8C4a/sVOcdvXdX0LyfOFRn8dNYR0o7OcJxVJf5wvW
         m8sze4XiLVHpaBvXoKYIXvp1HP6ocA2f/YKYVPw1EfKuwYCDqIWI5fvqjETx6gMCdy1j
         TDwME5R07k8+3GZZJtXRs2gJ+J+eKt/JK4xjBrDeGdaIQQiD7sx20txUP2pWaQUElJXD
         ASrgF0OzxEK+OWuLfCsQ5qBxe2ZhIlHR4vOXUaXR6L3x8YqsubTFrC1IAqrrBvUdmCZG
         klNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300724; x=1796905524;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/oLTqnC8Z641p9ExjLt6Hc/fKKVkK2XTy1eosL8um58=;
        b=dn1q3JhYKD98jFkYqwtcJmIu7357ADm0eJwF15w1hzPjwLwF0LGO9Ws4BEwOEQ+Y1D
         8/CnTgIX1RrctYs9tZaOCEiWBWHKQaHjqw7nsIVXhMA3hj26UXcsZ2qwU/widdQmjDOH
         kJGhfMX/3QVtzm+IiyuJjOy4F6mwLbt42Ulj1e+XxJfybyv63CSggEAOQzf+sgOVTdpX
         bLK+Td5VoTUPsRVYG0ryV8BGxzPLXOc8pdCVb6IGMkg2hzWjeWqd5i5X3pKQ22CX79di
         W0kLnBPhlbI4ClYwC4pHn/BbWmI2NrvupXX8HQF3FqCocNO+Rb+zhjpn33Ab9BbbuSk0
         616g==
X-Gm-Message-State: APuU4Z9acsYaffY6rBMNGAme62XM19GbTSErBokOvCjBf5HU9dPqnpi0
	74EVpYH6UX1YGV9CqQrgNTs1MU1qN/BK7MfbMmDFQPq4EnWac2u+RmNXE9VjjQ4mWv8nOyqZ/2v
	aGq0tyR0MsT3J+efGs+2rD4wPhxAl0Rd6EdnsOHAYnBs2Toeyb91raAK7sZGzNx9fynuR
X-Gm-Gg: AZFdTZcTrQF0TFm4zKdQGWvUdsWyXMoBRH71j8DeU+iidpxESkngUfyuxCvFeKxz38/
	lBCKQScMu26Mm5rAXnLAA8YmsPkq+cBEjCrvCzRdO9TJ+sF0VHmfOJEU91wzVCEESSxxRgxhgpO
	wBDH5QNg+CMYeEM3Oq7SwjpAhHUD7exMlz2oTqw3vNO6li8cj1+mqCeDHOl11iSwGwSfW/no8Rt
	DGJgEr31k9mjdJ6bPwqDUhM1UHZRkm3pRknWdXVaAEPpvifnP1S7QJxabWjXGK/BhINFlrOUq8E
	XsFMgLfJhK8MsrnJIT5JHT1jBcT8ZTeQ7TtPpjQ1+6VSmOoBUwOuKvxZ/dZZe/xprrJfEvPopAF
	/BX9ApeKlkn81sfSvMRlQr8Xyccvjya2PWPZg5V2xu4yFvoTP/4N8YoLRPpj+EKeJX7y6qA==
X-Received: by 2002:a05:622a:e9cb:10b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55e2a7cd52fmr18954811cf.1.1796300724021;
        Thu, 03 Dec 2026 04:25:24 -0800 (PST)
X-Received: by 2002:a05:622a:e9cb:10b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55e2a7cd52fmr18954501cf.1.1796300723626;
        Thu, 03 Dec 2026 04:25:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae6872asm1420695566b.13.2026.12.03.04.25.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:25:22 -0800 (PST)
Message-ID: <48b1e361-abb5-467a-a9d9-1bd70d923c3d@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:25:19 +0100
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
Subject: Re: [PATCH v3 2/3] arm64: dts: qcom: add Monaco Draco AC SoM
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
        Kishor Buchi <kbuchi@qti.qualcomm.com>
References: <20261126-monaco-draco-v3-0-0b603afa1328@oss.qualcomm.com>
 <20261126-monaco-draco-v3-2-0b603afa1328@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126-monaco-draco-v3-2-0b603afa1328@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfX/kb0SsT/1RoI
 vZSs5srEi1xSc8hb2z52ROaENrqmLKh270cQYvnmgdPqK9HrrCl40KlUJUHrFOFw+jjUN2Y6QJs
 UVb07fI4HcGoVwPMjvqeaJNaab9+ioQaq6VxU6e2m4fbdbumlzj+56LrPk7BQ2jI0bSeNctQN6O
 O29B6iObo6FlCGfQeqKmVLRiO6tXtc4MgjMSmGGqYShZqfDr70OEdgHt2cdcPVTvJNIv3z64Y9H
 6ZUXfo/VCpgpDLS07g8FUatQL2hAS6P25Mbi5cuVNVwm5UBl8gHOnwUQJHAy3sdzftM6qtKsdZv
 ed1kmK9MBPdrT/kHKSylFmvEin46jV3t0poUagERT+PIXZOu0rdBES3daO9VjFz8OeimWLxpzD3
 huSWJ+sGZ8XfKkKuzAqPt41XWWPFPOQ4z5w+MEPPctvZdXMGpxjvZSykLrU8pfDE+BsNNlVh9v4
 gzFu3YsPZyKIltyVf5g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OSBTYWx0ZWRfXwHJDPapLfDez
 j6D160q3fsRBhWOk/HtEafg1RrBASvbSz6mw8Uu6+F8APgpUO9Wr0k78GL+Bu1eKhgUDjsNuYVc
 LWdAM+olAsT1MMMYc9c5N3eELHwR848=
X-Proofpoint-GUID: i5XIMntafGpKeAqkmvE_LnmuqYWIjFAM
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b115fb5 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=5QQVrCH12brKHxtpdQMA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: i5XIMntafGpKeAqkmvE_LnmuqYWIjFAM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030049

On 11/26/26 11:34 AM, Faruque Ansari wrote:
> Introduce the device tree for the QCS8300-based Monaco Draco AC
> SoM. The Monaco Draco AC SoM is a compact compute module integrating
> the QCS8300 SoC, two PMM8654AU PMICs, eMMC, UFS storage, an Adreno
> 623 GPU, USB and UART interfaces, designed to mount on carrier
> boards.
> 
> The initial SoM device tree includes basic support for:
> 
>  - RPMH regulators for two PMM8654AU PMICs
>  - QUP firmware paths (qupv3_id_0/1)
>  - Remoteproc instances (ADSP, CDSP, GPDSP) with firmware paths
>  - Console UART (uart7, serial0) and secondary UART (uart6, serial2)
>  - eMMC storage
>  - UFS storage
>  - USB1 in peripheral mode with HS PHY and QMP SuperSpeed PHY, and USB2
>    with HS PHY

Why does the SoM DTSI limit the mode to peripheral? And what happened
to USB0?

Konrad
