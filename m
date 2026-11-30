Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037317;
	b=NBxVvOlseNU9TKjf+QoNlbbG49YjUFMVY+p9L+yT1Yv3H1Zz8sWHcsOmdSM5Aq/yjsuJ
	 wCzU9MeoUaPTVejXyKOjKvhUSv7TnqC9AiOSxAaSQmoRr4KVuW03S+5jJyiCCUMwu/2jq
	 0NG0bcUDJioG0iLs62wus1X7UN/KixB53/gVauwPQ1Gnyqi9sn8zBDamAa9DQPUt/2q9B
	 FQHC+DlhetW0uU/yggpvlrAt0FyubpnE9kxBgVn/wGpUUuOrmUiyv007rGG+dlJgen7XR
	 FA2D62oJH0Y1v5xk2tUUhqJYVw9hyDpk5fcRx9i8jtqxgVW6RfvZalBI6rQnPUJT6Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037317;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gAJ6nXJF7vZfbSGiNobzTZs96T6p1xk6ZWWKbfPaPCE=;
	b=moqzOsSUPuBu81k5Ua5a78WGvEEcQPF0OOl7ri5qX+HFnkj1/OksR5f8RXY/ArtWE6/L
	 9M3PD4Um7Y4FqhYTh0HPyA792buTvRd0icdC1V3DldmXryKbfuRvp2e15qbsPZSwlIRg3
	 bDyvm0xaeSogt0w51lrjobTufi0oqRZYFLGfyC4GL2XiOZJ+riz/3uT3U8HTwW0uOVVDD
	 bdMksxHjmGEcufhO0Tz+ZgQYzB9YRXa8fs2L6AwKUW6DZ/g97ep7B7fwH0Gm4nGnJ0H46
	 uUAbz+iQtmM4azmlxfDh0zboeeYimw5RO3NZpDTx09wzaildCgIgcHOMQcFusYaj6Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XIbqvYX4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WwqIqjcl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3EDA606A334
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 11:15:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3EDA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XIbqvYX4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WwqIqjcl
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9XkSA3935421
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 11:15:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gAJ6nXJF7vZfbSGiNobzTZs96T6p1xk6ZWWKbfPaPCE=; b=XIbqvYX4T9ygyMye
	QKx/mrJoblTowJEgjIlU2DBauj/U70Q8K8hSvFUe1a5e+HEonCvqIPsO/exIz/tG
	1BdKSRhoLHZkMxZXm8W+OT4SolfyUBWNWSbQ2MSunkp2SaAyYCsY1RiyfHG7lGo9
	9dIBP7TuOV4U/9p6g85vtIfIIQQCMQostwSrE7iWC3eIRAIowupmtjvzuJVUJYfd
	r5LueCliry94O4lGY2IO2Xe0G4HAXVGHeqaR4tW3jCMwY6ggqMLdlg1xkS4AECgo
	WM8zYfxeoaTWPcAXKfVlLoeqhaBmBOTUmGWt0QclZbiFkPDo6bw4pQCqwNfYo0Bz
	smcqxw==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyjh04-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 11:15:14 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9833e1390beso106171241.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 03:15:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796037314; x=1796642114; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gAJ6nXJF7vZfbSGiNobzTZs96T6p1xk6ZWWKbfPaPCE=;
        b=WwqIqjcll7XGXZsk3U0YYoD3Au/3Y4PbqcMXHv6yNqnU0+iIwGyVkyiV2XPoIHN7wz
         j5nDdmO+VjWRFdPvQMLH3kyaAxJhvg+V5+GFl0S9IcV35yLARPj801Ax/MJFEv/LlbOO
         SLnOdpjfIa0HNPmGb52qwvNOy42dU48scF0F/A7VAOdk1KXG95TaNtGTmUj9xgP0nX7L
         3ShyMAnrhF5Yt4VB7r2ZSNDsasKv5QkMS5tuTzpaXRs0fDEzxGLoPA3Ca6umgLPQvigS
         p61KMv0+zsTdVMEWFB8JUS0fAVFQKlYJ97jCHBZKVRd+JxazD8ca3vjrvSAdoX9XS/jB
         bDow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037314; x=1796642114;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gAJ6nXJF7vZfbSGiNobzTZs96T6p1xk6ZWWKbfPaPCE=;
        b=HtD36le1DBUQscgi5R+s40ILNN5hLfsDJ5BwrBYf2diuSIsjVDFWoqR6hvhV1EuFKL
         0r/QcfNgvgmTxA38l7ufUXPbKISg6VXfWDj3PRm07ZtZu3lcku8x//bkKyH6Ge9Eweeo
         6tSK37kqfAl3IfMiEsgOeQQ4veflxtlRPDOuLyWdl/HOrVyIv/9DuMg7aUXumgpmDB7i
         80IN8guLDQjBukv68yaPuFYwiRbTgwBgeayqljnX+48QBt9sxYXm+r9yqMI7v+1XiCvX
         Rpw1HuATAaCkM+/x4JKEjXG0eJ03Wt8qIADYwdnjjJHyN1OH9Ca5C2aetmEKhJMWtMO9
         tOtQ==
X-Gm-Message-State: APuU4Z/5ij/+c0LHPqFJ2PmnN2bPhWlX0wtaMuvG6WQoB4cGk61h4HSa
	hJwacG2qCT+Grb+7g1f5+6QiWT6oa9tveDKQ8ogypNfWz1UFwSgxqxEpawVIYvu0YRtQge0/TWV
	Liw62ngaJZJTnWDUkR/+hfb6zdo1n2bm18kCBcaLxIjYlMQh+wA29UcIrhXkK6frsxVVH
X-Gm-Gg: AZFdTZfGpIANd3baSeBTRCc5c9i9ErFTlcUDKNKSnlkSw4E2utID6BTFEL+2MMrgLve
	i1JpDbgD2xGV++5X/VoKw5b63UBMk4aGUXjUf+7RGafL2HLz2fZSBTbedo10EUnh8eEBRSoeS6J
	ifxFncN6yePE3QOrroWjxDiQlS7Pn7KQx055Nc5YzC5JrHrtiI3pacWZv7S6KDm5H8P02PKtOHY
	gUGQQiTEl7hd6o+u3qriXxIHVAuHUO+A05JOjextcKZKc9fL2QbDcD8oXH6+uqR9Ehf24BjB0AA
	jbSjnl32MeMQW/AnD3LPlN8bGmVpy8yNujHZKZ0IJuz1Ezoofi5o4qTxFpEL+T5HBalWM8w9v1i
	zvZwOl1duzfn6X/5VUVJC0n7KPVD/hn7rlrWxOGzCnK7WWByCPpD2okE136Yhr1vAnRgkVhk=
X-Received: by 2002:a05:6122:c2c2:10b0:5ec:b706:37e0 with SMTP id 71dfb90a1353d-5ee8ae3e277mr21982459e0c.1.1796037314251;
        Mon, 30 Nov 2026 03:15:14 -0800 (PST)
X-Received: by 2002:a05:6122:c2c2:10b0:5ec:b706:37e0 with SMTP id 71dfb90a1353d-5ee8ae3e277mr21982439e0c.1.1796037313782;
        Mon, 30 Nov 2026 03:15:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc42easm1139115566b.60.2026.11.30.03.15.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 03:15:13 -0800 (PST)
Message-ID: <9b728dd9-d20d-47b2-bac8-491c90e1e8d7@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:15:10 +0100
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
Subject: Re: [PATCH] thermal: qcom: tsens: Fix potential repeated removal of
 shared debugfs root
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261120173533.3924126-1-liguangshuo@mail.sdu.edu.cn>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120173533.3924126-1-liguangshuo@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0NCBTYWx0ZWRfX3KRvzJcUEu5K
 yMrpaeEqAx7+tTyIJLnYyDlj6rRQMjE1HgAnw8hFF+d+cps2ocIjnn5OIGB4p64uMvnGuHnMZr/
 8CvpoPsRy0URRFYDi/mAEYs9lsNwHI9UZpinAZG7bkUBB1mUK2mksr6qSisPVqrYgyqdvleTMWf
 7dmMZiMPGHrHTzYTGjvvxVe+GnRvl6a/NVfkP+hSjuq2ABaqRMg00blCfBwSmtkX3hFYTifkvOk
 8YI8n+XJKDcq19+WzKjSb+OCJpJefKllENSca3SgkDlIcMkJniVO8FAD12gXgoufmCNR1VedHSm
 iRJFPazVvAwt3IomXcK7mc1Ccq2pihSQv1M8pNQ4Ib1nSemrZsG9XOVEWzkZebAsj+/86d8bKTD
 z7/5jB4Gteupk0fDQcLK+yhJQt8SQPkqEzqZg1OeMX9DcIFZJMd6kY5Q75ybvyCSv+nADACaXme
 0jSh5JAlMnlo4gAb2nQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0NCBTYWx0ZWRfX05amVBoOX+uo
 KYZhBe1cVSww6usi//0uO4KaSDhqIzZlMvf/nVe7OBboF/03UsU58WUCf0i5qCrxaTZkNyIHIAJ
 K3mlKhQgu8c38C4rkEOF6zETMFiEH5g=
X-Proofpoint-ORIG-GUID: jrH21GMkfpBnwAymkdqmfu9XWZI0IRK5
X-Proofpoint-GUID: jrH21GMkfpBnwAymkdqmfu9XWZI0IRK5
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d5ac3 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=AFDIIiyOeM0HI59_YTIA:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300044

On 11/20/26 6:35 PM, Guangshuo Li wrote:
> Each TSENS instance stores the same debugfs root and removes it during
> teardown. Removing one instance therefore removes the files of its
> peers, and subsequent removal operates on the same root again.
> 
> Own the root at driver initialization and exit. Each instance only
> removes its own directory, leaving the shared root to the driver.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: 7c938f4837ab ("drivers: thermal: tsens: Add debugfs support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
