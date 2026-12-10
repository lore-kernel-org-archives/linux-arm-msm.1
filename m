Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895416;
	b=LGvrSI+JgSmpgKBxXt1DSAMvBmDStx/qIjJtLpNBOv5jShNYr5cEqUgMFO41rXTBuK4Q
	 54Ebzj4WIRG1eSLln+xcYpFzrRQ9odUpnUvn7vZjKUpnF/aGlfLL/oMz4SzRfNzSF21dH
	 H94KwScngpz+jiQ+QytjE/1qYsYOOTtZUdiVUu65p3wMc8KUSG+Adb1UglIJr73etlrJt
	 DGBE8W5LztVi/nXa4Ucd7OHuNTVisnE7Dy3wIg5nREqCsKsUW91/fDxlSVf3lzYEJlkg5
	 N8qougTa9+xNKnKnQE3TUc/c3uNiJb7hdz/HrieS14i1d8vsv/NtFSAhqT+RmNsVQvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895416;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MKxvAP94bk8w75A6m2GfoJyqQNwYE8Qz6adXW4bk39Q=;
	b=cIrapeLpGV/nSSX/FO3m34ZkJpztIQry2L3pDON44n0ULQGORTBOAlAUUitN4AcQp445
	 /i3dWzEO5ngebJlLUJogWZaKRi3HE0UZcVO5G8erIxf7PrVpBLJEfm3iV1wmJIxaEyc7F
	 rVeIVJ25KVoxSaAq6jC8gBKb5HkBVS+Iqq8kW9wpzkLL3FTpxaRCUIzah2nMRrBXj/PVM
	 NFth57/DRYfwBEviEONC0NJEzqSYe3WYOtYtxwfjdXOryszK2FRyGIVApfh/9qvkJrhbq
	 7KUyL1+EBfcTAaLc8YbFYvCfKNhvh+iDr7uzFSHYWFNlZAEVmZh1h3P2bQsvBb6qhig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I6TYM4Sy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="jo/qdCIH";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05E01606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 09:36:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05E01606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I6TYM4Sy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jo/qdCIH
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA692pd4012932
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 09:36:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MKxvAP94bk8w75A6m2GfoJyqQNwYE8Qz6adXW4bk39Q=; b=I6TYM4SyMEg8aV2V
	Mc8s7cwZZNI8Te9KX9s3DJXi0oA9rRPP+QEiaNEWzY+oVKK81H3ZvRYFa9vJFIUQ
	cthRmTKcx5jZnuLGP83TFOAy+ElNaLYdkH75j63/KBYEeJqBFU5lqgoLgaui7338
	9sRRq0cNaK3sQE3PX8zYRq8IKtPXbY/98mbZJOxvbSyT0AICggFALmw+DUwgTN4c
	GDRZILcwV2Fq0DvnOu/wMXMfkkaO+gcoNR5oogX73KTlOOc0AVgWf02fzi41LPgc
	Uz7IMX6J/zC7dMaQHkIK6h/geSrFfedQzHGvCqay6SLWi2dNM9XRXWEhMnuCJbej
	3cV8Ug==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfpje8reg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 09:36:55 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53630cded29so3886991cf.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 01:36:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796895414; x=1797500214; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MKxvAP94bk8w75A6m2GfoJyqQNwYE8Qz6adXW4bk39Q=;
        b=jo/qdCIHkv6uNDFvplNMaNZs+J0YENdXkjGPSLRlmYQtemARfn1wgMflzM5fiUM5ht
         wqkrBrMzmo+aVP5rRNAmslSoD9VSAX85u5tlr8Mw7R+gLSICjriaxOZQNeneg2DiZ8pj
         pwUQ9GKx95h3Bo2hRVeeXy6lpS+PfsQbe6Rn18ZIJfprC7YsgZOrrcy/oKg1ARF9iPX4
         8JumDZsWMSgHLj/AwaK8JSng1xsqjc+QBOalTeHBqSe/R9+hIeN8OrfVdpC2Z414L/sw
         AbWGS7NN3rybs1Mo8/Lg+uBXI4ta05kpQhljxedQdut34I+1ahKWohTYSixUAVr0JoeM
         AJVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796895414; x=1797500214;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MKxvAP94bk8w75A6m2GfoJyqQNwYE8Qz6adXW4bk39Q=;
        b=T/4RYUai1wHLUeWadLUISz5HrnTvGwA82GC804kjg63oJ+UzH7Okgsx5vY4xdNHLBj
         B+WuD4b1T6kyGRve+5ta1xwiY8TdUNShoSvLFj4je7gWIKLq1M5KTmeMkhLu8WQraE8J
         vlRbbTbZwquLzxzhP/JQvWKWMVHLg0d/oMyuVtNmT/U07z4S2NYOpzVQmlEkenQ5sZUa
         0gk3NzBXB7kbJld8NCn5Zv1NRuXzVpnY8AX/OHgDsAyYnsFRLBiq0NPRuxxJ/8QnE+GM
         w4wfYa5AigmoVkpsxywDEwUr3omBSqpk6Ml13+HB6ACxgcmWwtiIOD7araBREfpOlf2r
         Uh0A==
X-Gm-Message-State: APuU4Z+odhIHWbauPyEAGXODrsKsLWCPg11KgFWPXUXyfBhbon1g5MXT
	pN2WRCtMxbZO6SkoQ8UzOivtpJ2Q6J7Y8w+aiWoPNlNDKNa9Oul7x5ywRkRbV4mlA+KjOQxTAuu
	3FEbLhgwR6VgDkZ5KuNPf8O+xxEIOvIXyH90Vy8uCFisnO6/lkeXWtN049cd819YVDfSx
X-Gm-Gg: AZFdTZeMfxdq2xoIYbWq1Klf971FKjQlgRnjaGkuwAjODnGrJNxnvaJTknQ43Z6hSEr
	WkRHZ+kl9PQWB/8eosLDON0WDbODL8fr0ZcfxHU471XAhrNYpjKqyrxfCQr9KXqve3fIs7oJUaX
	MpZP1f8+x4k1n7n5L1O/gpgCurPeo3HM8TJszYr02qOf0zFVEgfWXa/k1HCZ4mUJXBeeJldRhEM
	ciZ/RmSRgvxNMrEaiTwqD6sQ8I1ZakUT8sjQKuzBvO6UqR1dkc/GEmkXlSwa0cUl52CXJZls5FA
	c9avpS6RDTOOiaoRpA9wpYV2gTOcHIClsQRZvVx9zNVbmQwqmPbnSPBm5+ZasUi7PAeVaiVFZgi
	iwRBp43+pAPoszCYr8B/GrzHGBXT+sOvxTGWz/0f/lRdoIWR64kQtBwrcxQnyOL2Nn7m+fG0=
X-Received: by 2002:a05:622a:e495:20b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e7da65863mr71633761cf.4.1796895414227;
        Thu, 10 Dec 2026 01:36:54 -0800 (PST)
X-Received: by 2002:a05:622a:e495:20b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e7da65863mr71633501cf.4.1796895413743;
        Thu, 10 Dec 2026 01:36:53 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c93a61sm172172066b.77.2026.12.10.01.36.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 01:36:52 -0800 (PST)
Message-ID: <2a71f124-2102-4816-99cd-48383b403d5d@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 10:36:50 +0100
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
Subject: Re: [PATCH v2 1/2] soc: qcom: pmic_glink: Add RTC client support
To: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-rtc@vger.kernel.org, Raj Aryan <raryan@qti.qualcomm.com>
References: <20261103-rtc-glink-cleanup-v2-0-895eb6e8d890@qti.qualcomm.com>
 <20261103-rtc-glink-cleanup-v2-1-895eb6e8d890@qti.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261103-rtc-glink-cleanup-v2-1-895eb6e8d890@qti.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=EdJd0/mC c=1 sm=1 tr=0 ts=6b1a72b7 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=6XZrtWJXfm37MpJK6OwA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: aEnnC6MB4ea_5-_--h6dAG2GP-3zj7lx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAzOCBTYWx0ZWRfX7Fce0MNnFpY2
 DssEYnISzjc0aynOFZBrHpkWYO2knXcvQ1nG/tizJscO+22B+7mbPY/CRSjal1v+I5TsjFgZ/ZB
 uJidQC3P4/8hqIc/7L21xEXZDeZYg2+u8+dted4cvKuza0qsZgDzM0R4yDhAtaEYC/eS1uBGWT+
 B2xtMNuKVxWFrjy9Bwxj3dl55O+plrZWTcW5ngxvOINibDi2XQRSFTleeokTV0f51ftOdNdNRIs
 QPqlpdVbUqDVpgJYs/IZfv917B4ZWpmK/zV0kzvl5mtkyX+2V924MhruN6XpSIVrwLZ/EVWhPhl
 mWBfF+iCvoV1OeTqBNmeU5WeIaepcWxFctUxW0W9CGC5AmsbCJAIODwf/ZLZP17hn7LzvzR+Tdq
 xrRF9HU+6Exb6qkPK7nS0OoToyfKU1m8M8DTYw7lZkCrFTvMXoTy1nmIcEr4MkV/KfpEs+GqFCy
 J2BDdz7PuEWZnDZyEBQ==
X-Proofpoint-GUID: aEnnC6MB4ea_5-_--h6dAG2GP-3zj7lx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAzOCBTYWx0ZWRfXwr7hsnE1NG/L
 tgrszDlUGRHvFelF3NzL1lH3SMvEcjcmmxwW1++0JcjgCPLxS6sRtWivk/NSbXrwL3mMq800HQl
 jctoBj6/hWUi+JkDViNdZYCdd4hnkp8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 malwarescore=0 adultscore=0
 priorityscore=1501 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100038

On 11/2/26 11:42 PM, Kamal Wadhwa wrote:
> On some Qualcomm targets like Hamoa and Glymur, PMIC RTC is only reachable over
> the GLINK interface, so add a new RTC auxiliary device ("rtc-glink") to let the
> new RTC glink driver bind against it, mirroring the existing
> altmode/UCSI/power-supply clients.

[...]


> +	if (pg->data->client_mask & BIT(PMIC_GLINK_CLIENT_RTC)) {
> +		ret = pmic_glink_add_aux_device(pg, &pg->rtc_aux, "rtc-glink");
> +		if (ret)
> +			goto out_release_ps_aux;
> +	}

Can we probe the necessary opcode early to see if this driver
has a chance to probe successfully, given it needs a fw update?

Konrad
