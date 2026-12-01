Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140395;
	b=p1Z4wcbrid6k+X+MrWWgNUgEXddilG58DrZCBWcu3S16B58IaeYOGtMCgdZ7AIUz7jMp
	 C1ZOY/9GTBJY5MMU0KueeqMMbA64CpPqen0hNW+rW03gMKSGapuqBneGTDbh0+CZI5ISO
	 ckXT7jfO+V+tIkbi3Kx6FEQkPfSj0mxIiqD36zY62BXIF5OYWAfLsE25v19Wf2js4WWTe
	 7hl6we3FsQPbpTKnK3y8kTnddWRpVL5MxjKw+/vSnZKDxnRDWHFwCbaaUqFDC86Gp8Shy
	 FOcTo8MPkLxQAKDXpGUeBhpFpnJbPwsbbkyB7nxpcysdzlMk2aAv16jovK5bHgVe6rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140395;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=58upnlWs2CvEoIL3VMlZkNgeG0N+cOTnScxG4SIakjY=;
	b=jayT1ybZhTUfGzkp/RzfLRQU6ymP3EOCdrwsPZLo7Z1CaMkuU+B5x9ckNkBkdZiByAre
	 B867HtIae96tQGMOnAzchg9VaQgQYqvCgDXmjAX/EYTejGIo28xncOwAArfGqfFGLY9E/
	 5E1NEzWNdbAK9iV0tfsO9/cRwAuz7o8knZWwGLVKfJ5Ryj8MjNBNdcVg4z0Z5Bq7pzvbW
	 IZ7uzSG4Yu0IX4oprskHwVI0zszZaeZHYcKNj3hAMm99LK3ZrD5XiwVvjcWCUBsrf9XlE
	 MC+jTp9WmXEWFHKVHEKM4zYW5KOZGU3VZojicTOS6c5CqCJ7ytx0b+KNXK0e7a8W05A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L3FvuPSI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QUb7pggE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EB3B606A320
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 15:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EB3B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L3FvuPSI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QUb7pggE
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6vtK1451507
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 15:53:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	58upnlWs2CvEoIL3VMlZkNgeG0N+cOTnScxG4SIakjY=; b=L3FvuPSIYukST2+7
	zRjeMOEN2ujDZq6S1YR4+pzC+71TX+cG2ugElaEMlzli+kPBTWtD3DtBgMM/KVBE
	fLEX2KWOMmidBGwixnfj1q//J3BhljNZXym2K+gahgyHMnFpBS2EO2p86KjKXyEI
	M2MS5QNXzVWEPMLnrZ0oWX9YGYZiKZAGPxaH4+d/Jm58o8viwbcEvhGObc/2rV04
	hOmSQoo7q/I/2IU0aRDc+OAnOCybnw7KPH/RvYOwJ7c5+N6uqeiH9/hew1+66PWc
	4qhxKOlK58YmElaYkfJRe0/PohBkwsy64CbRJgVsraWM6oPHw0aD7JmdjX3V+fzp
	1DrkLw==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts2t7u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 15:53:14 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5ecf0967947so575740e0c.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:53:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140393; x=1796745193; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=58upnlWs2CvEoIL3VMlZkNgeG0N+cOTnScxG4SIakjY=;
        b=QUb7pggEENGJ2NtVb5cWykrfMvSSUlXcZr+EY3OZkW5KNX57+R8EY9+VY+xUo37Epc
         MiC4AS3RSsl/X+DnsmHcdV6nNqHMxpIh45ueELzgqZyn2kzagaVlGoRGQ66M3Z1yFKPv
         /XtM/gptbqWuvPMx+4ccMy/pxXU4xBDadxs5Lckff5sJbkWZuGCsvjNeAR0ml0u9CEmX
         jTJvXAsg1yz3cYuo5wqYo5O6WedUNNyGNSxRD9ObAsTTqqYDRfA0gFVz8WP5X+pQGBDn
         mDise0ArVJi0u/Hkv1/W0FC3FOV5blirVTAOeXV7+y9LRh6uJlzrP8mkxixR69gjgDCA
         E5jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140393; x=1796745193;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=58upnlWs2CvEoIL3VMlZkNgeG0N+cOTnScxG4SIakjY=;
        b=PrxIIezz1tzA/aTJa89Vu2gPvy7Ics255+5ksGxBWh0y7YjTGMuFWpyxE3LcJyR1XW
         PArftDH4W0an2qaWwbbkSWSQT+rudpbC5J/arDrm9IictLshbp4OZjADdVaGsGTZp7cG
         If6Oz0iEyMD6ldR0MwTHJ0frCaQoS1Fb/rAl2FuCpG5b+NLgAXpq3xcdyW0StVRal3uy
         n1Uk/rbZv1XUgHVHxQpjXT2xwut3z8CkfEXCkYJUsgUzr5CSQdNZA8h7Pz+pqy6fQWPx
         agTgyQVcxSbD6wWu5qmPVQ/zhG96+Ru5C6EdL8bX9sbcVXFUHzmEblpw9vCpC48Qg1hG
         EUxg==
X-Gm-Message-State: APuU4Z/6QdbsPdq31+kw7HKqqiD1jTJgZN0A6cDoeB4/T4qak3DN+Bsp
	v+B6xvIj5KvcJ6KxlpSNCEnbbJN/Vye5NVO2j6W9qWDP4npi8kQGdYYMR/53X/EZ+ITsNPfpic8
	Fg73RpX0lm7u6oZTwHGcFjY4k0l8V1MX7YvyGaV78mkZaOsT17YLfADH704IkOm1U2q3j
X-Gm-Gg: AZFdTZexF6VaDhcUeN8Ec0a+mtLSB2xri1o12r4JH9FsqYWOPcjLyUTw78Y2pQyQTHO
	ZgVI/IgmSNxOe9ebvj5CMUCq+XCTOy9nmdFyDxocF2MprWROCnJWPYhphCEcSG4iMmnuozPyjRA
	4/SeynbMfM9K/4mbhsUGuiKs4viDQOedyIGOGTA9tzSJa2IS+TpZYOXHuBdWWZgy9U2nvp+E9X8
	c/bUP9JBaDSKYllbIJ9EHYefq+jWyIbwVGUWGfX5etvsDAqf4DppqQCUZkmSGmsWhWHdAlS+poi
	5kWkDW5YWEwY4XUwQlPIWQONF/UI6hSuj7+21uOEEKLqs0OMb3YQXIYOJgHt78aDKcbrqMGxPSt
	AmcohGg9Ue5r5tR3Id7qCKRcRFdBaDY5W7fcM0uTdptQS2jgyjunqxDrWVvFeUNv96VfMNw==
X-Received: by 2002:a05:6122:650b:b0:5ec:abdc:bb72 with SMTP id 71dfb90a1353d-5ee8ae6b2a2mr27228732e0c.2.1796140393371;
        Tue, 01 Dec 2026 07:53:13 -0800 (PST)
X-Received: by 2002:a05:6122:650b:b0:5ec:abdc:bb72 with SMTP id 71dfb90a1353d-5ee8ae6b2a2mr27228682e0c.2.1796140392880;
        Tue, 01 Dec 2026 07:53:12 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm292047966b.26.2026.12.01.07.53.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 07:53:12 -0800 (PST)
Message-ID: <4d232225-9653-4864-bfda-f2ad846484c8@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 16:53:09 +0100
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
Subject: Re: [PATCH 1/7] dt-bindings: pinctrl: qcom,milos-tlmm: drop
 nonexistent gpio167 from pins
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Luca Weiss <luca.weiss@fairphone.com>,
        Sivaprakash Murugesan <sivaprak@codeaurora.org>,
        Selvam Sathappan Periakaruppan <speriaka@codeaurora.org>,
        Rajkumar Ayyasamy <arajkuma@codeaurora.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Martin Botka <martin.botka@somainline.org>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>
References: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
 <20261201-pinctrl-qcom-pins-pattern-fixes-v1-1-4cc1a5c7ef72@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-1-4cc1a5c7ef72@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX5Zbdi1s/1bBK
 JoDTS4FnprGwkwvcEDHRzSTzhQfr9t4d71t1fXIuXZ4vKpMLA8oLeMgqJO8q0g5g+rrty0qCLBf
 A6TLcTlI+A8qZk+g/jg6zq4V78pQhXgF2knc+b3sVtREaH+0E/oG3hm7n7782rhi98+J3S5dajC
 sUqru3BFqlqtwM9Jhxg8/CPNyE5QyfZplzGb9lnaAovrW/TxdHVpkoJKRprugqThFX635N0B1M8
 A2mjIDzTce+a7p0yLvIGBkglAiPhp1CWdZN9dr6nWRkloSJeGbmST7qB83cDqGWefm+qXxVXpVr
 0CLrrFDlbSI4xoa4cZRThlxJev+kElga6GjxDUuu7uckqAd/nN66IaVEfEik9+9/LbnXdC3chWf
 JDz4J06ECENmP+UexovlA0+Ld9T1lDm0ej/y/EPFL/De2xPqubSyOuCyDGF43shUHw98n4ZpOFY
 K/0mJRnoqzI2I93YLOQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX/psCNwj71X+g
 y+gg2EYzjRJVOx8Pb5jXEAQ3cz2nbaKrVf0c8rkUUnya2yoZxuvRTn7Coq0qosmdq/nWpe/X0KQ
 ATu5Tpg3yKJUpapTGKHVXViCX8s5RrM=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0eed6a cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=2fITKrXlE13NVbvGS0gA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-ORIG-GUID: gKxzMaWj1_KcOj-cLgvQ8QYicTGWZp5w
X-Proofpoint-GUID: gKxzMaWj1_KcOj-cLgvQ8QYicTGWZp5w
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010063

On 12/1/26 4:47 PM, Bartosz Golaszewski wrote:
> The Milos TLMM has 167 GPIOs (0 to 166), pin 167 is UFS_RESET. The pins
> pattern wrongly accepts gpio167. Limit the pattern to gpio166.
> 
> Fixes: fd7dac34fda4 ("dt-bindings: pinctrl: document the Milos Top Level Mode Multiplexer")
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
