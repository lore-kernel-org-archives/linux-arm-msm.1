Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527457;
	b=uqvBN0nnl3eWbUuPzROR2Ol+GkiLsvNCdXmTU3XhAwwp9jQmhbxILL8gQsiFSEw60YoK
	 dD+VAFGonEeVJ03dI6RNTc6EixAjsvRMgIjR+QrvPskrDn394dEnSaCZe0qCigVzJMXKe
	 ig7NHkitgcOjfc3fh6MRJQpN69eC89fFNt1FDhPu2mGaqDVeGwGkPKv9B4EWl3VxtvczM
	 QHTiyK98b9L/ykWDcJCc5Gvj7StClPwRUM8aQSkM8iPHpewSJ+NSsE682FLpIe+yoYzhC
	 U7Dthdo8Sg6i4VQMOoXsRwAyHpj7PMrjkfvBUxUHIfk/L42r5MUBVUbZXL1XsbmyE2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527457;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hrDyXXq5u6wtVSwLCdTxSXcdJ0rSdEhVUAsqupm7ta0=;
	b=gK1jG3BOKXQemT4BbzMTermM5MaEQhNnwGEFfCDeJavRn8qqawB+NNTzqsVxKpPhQINL
	 XVdyn5CTpiKegwGprhQjGTArhydJWJ6xHOHqhzPulDsrV9hXLqBohXhbPE6JkGUny63zz
	 xCVopAF7aoCLy8JgocepsW0LQPDVFwBL9VCBJnlgfiiGtZTWn0CANEXEUqz7a3LKYhPAt
	 Yx5FH/gL8Ujp/Kks6RN2Oy8Ipzcn9UKwsKpQ82BENFe6tlDSsYhcaVmQzT3mNHJY3mDub
	 K4WDL4BOOUZ+cXXDWoAr1g5VO2jqRPcGt9tsdS+DO0kxoeJeRueGH4N41r+CPwSMRwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gBILOPo6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ft7G56UK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AB02606A334
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 17:10:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AB02606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gBILOPo6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ft7G56UK
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8U4e1232676
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 17:10:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hrDyXXq5u6wtVSwLCdTxSXcdJ0rSdEhVUAsqupm7ta0=; b=gBILOPo6Y1lpHUaU
	u1ZBL2GKP+ziLMvnNe5XsPibMGUDUWyeR9APAc47zJ/8hhddYjXVhqDPy1LLJAbH
	Y5d6XdG0jcq2SGUIC28kaDJA+bWUH1BogB4p7yW6gTIrH47hqZRaFpg3s+qCXn2P
	zb74xkA3V6wQUmOa96Thjc7kbAxbvKqrRYg7Va7lafOaCn15aG4A7CClxxB+TkIm
	axHcPft6/gc6AiMb9NObsRbjhESs4fS9kg+dgHZGfcKdsghbi3Rb+PnOL/zWOdwg
	bdDx+stcONgZLAMsSdQODHeCjOlAm27ZZKDwBZyon1H+sNukvf0ygj2L2fQVuhSQ
	4HTjVg==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmbb2tahx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 17:10:55 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f1c686e60dso38252e0c.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:10:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797527455; x=1798132255; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hrDyXXq5u6wtVSwLCdTxSXcdJ0rSdEhVUAsqupm7ta0=;
        b=ft7G56UKFu0ieZbho2QsUgffkxgtmLe4ghuqmL/keF3x+Y5n+OCsNIQibKTtCnkxod
         tjSzDd5oBoTQIyWDe4Vdzny7QFcCeQlGjHP+bOoi6qXbk/37PcxadLXZrccboFRpiGDr
         vWOJu7AMqVd/vrlWidmag0SYInUshvobqLShXaPtmLkitwjWuMFYNwszrQcSHi2RFjF9
         WGeivcEXZNp1TIaaPgMhPDm3mq20YAtDdnhqvxvsxFQO3SjV1iMCPvuwI0gWVqoc+RD8
         NrhJRrN3RInkCSplr/srkBsMWuD27/P5tLAPNcbD7jfvPf+R6/ndo+49piC6ydkU+ocF
         IWwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527455; x=1798132255;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hrDyXXq5u6wtVSwLCdTxSXcdJ0rSdEhVUAsqupm7ta0=;
        b=1JLmZFntB3n7+AD/PyP9WVQOo4FmPzbTvRxhgSJFMjiINVTPnVPpWewChxu8UhSYLc
         Z24ljwmp/ddigDh+CvYvkwJCbo9LmkVqg6/BdhNbEcCrSHigXgyrI4EmMy/iYnVMIEgm
         E9qd1rARIghEu9K0yGD1VDBe4CO+D/qvBrzYCsfkces5jHQuYYqNYjmYwu6CD+TtYh5z
         8V+H3cebUAnYKJN5BKN1tTCstuimSP/KNiqagVKSEvqeuq9sKG5tfcpMULvf4Qp+br4y
         GFDNnZWU1IGNE65k53oU5nAU0kM+QYR3pJqJ59WAUydFyvoFyCkzAfd7IqRI668+So40
         /4Eg==
X-Forwarded-Encrypted: i=1; AL+hErEuuhX38mp8O7pnQfr0swlWepoGruQkCzjeoPmIuIhMy6pmAKzgwFA3SyZ567WYa8aOdsTGrAO/nUuDoVco@vger.kernel.org
X-Gm-Message-State: AB4q+uErfnXQFM9hebQfqBmTf0px5pV6y7Gp72NXmhmHw4yPcXwT1xCB
	RqvddR3LuWMPIMp58R1+bQKv5tTim3pLcG0utAZkIKY/ARmUO4RPZscP4nO9l0Jsp0CmNmuUE+J
	Ukb56nDVOWfxO7Ac41BYzldhkzUaAkc4wtyD7E/tMi8nGfZ0HfzzNHUM9G6/c0rGBklf/
X-Gm-Gg: AZFdTZdccTIvymZJBv0XcPLZTNv5orGh6IBnI3wD7DrSdIlN0+Y03lAoyPaG0ZHyciO
	CfR2TYWeKzhKVz1tRUacro6jlXalZhw5RPQZwri0fhtAXGGemH+HTX3mef/VkLsFstK1KqT8tMk
	76lD+Hy3TDDjk78XSrkeDV6MsCIMLcm/l/ilYaCzCrUvk/x83YgOKHrHjfBLPWVrW8G0sNcA3JA
	3L3lgjon72If0SNTgyWD3NzM5EBHXmmFXyCJ1oZoUe1/DyJ2p496IMJpyoYyZBgdpFP91g9kv0o
	VwF2XfD6iutX9l3kHYTF5gmBpAAvKyKqWBqzOWcDDEIeBgC3uMMuvqquFswKRoBshr4wmKDLBbp
	Uq6jpeoeEDHpzzjBy7pf9NoGWTZzzohFECS3eYuzcIkpBQNnCBWpvnmRAXbzS+dBNxgedZ7yCxO
	X82iw97g==
X-Received: by 2002:a05:6122:6857:20b0:5f0:4838:564b with SMTP id 71dfb90a1353d-5f1bf8fd0acmr1597766e0c.0.1797527454748;
        Thu, 17 Dec 2026 09:10:54 -0800 (PST)
X-Received: by 2002:a05:6122:6857:20b0:5f0:4838:564b with SMTP id 71dfb90a1353d-5f1bf8fd0acmr1597726e0c.0.1797527454251;
        Thu, 17 Dec 2026 09:10:54 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90dcbsm188147366b.28.2026.12.17.09.10.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 09:10:53 -0800 (PST)
Message-ID: <cd3e7349-c1fd-47f1-8b8c-a4a86b08d835@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:10:51 +0100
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
Subject: Re: [PATCH RFC] arm64: dts: qcom: nord-rrd: Add lite variant for "AD"
 SKUs
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261211074334.988348-1-shengchao.guo@oss.qualcomm.com>
 <4091a7f9-e01f-4160-809d-06b39b5018f7@oss.qualcomm.com>
 <ayJd8SiM5PAphygc@QCOM-aGQu4IUr3Y>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <ayJd8SiM5PAphygc@QCOM-aGQu4IUr3Y>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: BPE4FLoHyIzonjkiyoM7f0EY-oxVTFII
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2OCBTYWx0ZWRfXyeAlYewYIELo
 4+1IKPnF1Q6cBO6Kej7YLZzIUWhiXIdM0KWBBHH4ah9Lnq6pUJlstfYaPNcRZp9A4XLLukllEeC
 2gg7xkrOxU5o2RkpQEtmcFZZzbD8Q28=
X-Authority-Analysis: v=2.4 cv=WrW+otfv c=1 sm=1 tr=0 ts=6b24179f cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=3N3u3Bh3kxdobwIFldIA:9 a=QEXdDO2ut3YA:10 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2OCBTYWx0ZWRfXxdUJMJj+RwAL
 VM4PwGl/dBmMWasEESITA68lky5qvDMa+DOAZvlS35+SgVDz/Xrl4PlXpNrc+MPQpnybpaCNozK
 41IZrSTYngtvG9JXAZC0aIVfRRgW2ZDj4kiftA02aVBlPGRW3AX804fz2/jTp0IjEZfdeZKc773
 LxoV0EmwKV+2AZ/D/OL3d7VzVK11K28hPLZt1149Lp4sdOIlxMujky4AA6gsy2Wi3uiolzxkUh/
 rjsFRzkc5gbOdz2lCiz5WEQEBWM/wghCqh0+yMVzx/w3c+24V1olZCISE4krJyFAd+dCV9qBHkQ
 ulxmh6KeVOFNxOjPBMcTPWH7S6uzEpbpzPq1tplwPdvsL0JX5a81aKr3eXujQevbXrXPejdWC2b
 a7ABJgflCiqTocFmDIyVBHx2mF8NyINZY2rCR21PXFxs20L0+ukf2mS5pI60l0eXVeFc9undICN
 dxzcvDONKBEp0a8ij4w==
X-Proofpoint-GUID: BPE4FLoHyIzonjkiyoM7f0EY-oxVTFII
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170068

On 12/16/26 10:46 AM, Shawn Guo wrote:
> On Fri, Dec 11, 2026 at 12:48:18PM +0100, Konrad Dybcio wrote:
>> On 12/11/26 8:43 AM, Shawn Guo wrote:
>>> Nord lite SKUs, with code "AD" such as QAM8797P-AD and IQ10800MD-AD,
>>> have NSP2/3 fused off. Booting them with the full feature DTB results
>>> in crashes when the kernel tries to bring up the fused-off remoteprocs
>>> and the NSP2/3 CoreSight nodes.
>>
>> Is there a QFPROM fuse we can read and deduce the state?
> 
> We do not want to deduce the state in kernel, do we?  Kernel should boot
> with a DTB that describes the SoC correctly.

Right, I guess that's true..

Konrad
