Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326196;
	b=KiXa7E/XMexACmv7/s3Etv1bMEj3pWuYWGn+iVnIy+vKZCO0lhiKUo+YKpD1rEO17ZyQ
	 hm7KV9AHMS8WBZZPC8lDqO3oSc+xbmFDBtUEK0B8ZObJTRTgCbMW919oKkyIb7Ebq4iFk
	 /IkOzmdL/efVA+MLM79mgactVMD/8pn/91ZVXa8fc2UV9+otcmxlEsHGkiK8zvy53IIGv
	 GbO4x+94/xGjaHbynU7hRCDId/vUIn6FD97oBPmWDQkYIerJOx5JieRf78bKMVGipAqmD
	 uIz6LuMgAtvx4mYGM5/455IhGTlvOJNkKGEX6GL2zumaP1NXrxJcX5iv8yeilhYxgqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326196;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qgvEOA555ajiET3lXf9TVBIXF88VweOGMr5Cgvitpoc=;
	b=qW92DJOvt9ZzmRLvWWMhpfia0397K9dTjMJhnW4Anxdt9TwObnBnI+yMGH40NSMDwAzj
	 3SOSMZsvvs+/CLWVaThdpjzxDq1YVsNwYj1MQr/S3xD1/Govrk0a2imxSCwGqiCc4yxpz
	 wvRPsFyhEX8WkSz7u+9IqodwESeEkd0r/uN3DQ5RejXp48YJW02VhwUV/27BVYqRr1Q1T
	 /GwHZ6i4Cte984HOKuo2LzkCw2nTgDn0sEmzU/8/tjxoSkPD/qEXawui1RffCUh8lJflz
	 a45rwsQYgDPMQjMWUeDTxob+3S211X/UQZNX9Q36+pNTn5MExS7zd5EDo+MdVKcNPig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="bqWb+/+3";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Y/8Qtq/E";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0A26606A33D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:16:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0A26606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bqWb+/+3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y/8Qtq/E
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9AuK32932559
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:16:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qgvEOA555ajiET3lXf9TVBIXF88VweOGMr5Cgvitpoc=; b=bqWb+/+30aC49c9r
	WThO1mXlAk4j8IIcI6qlj9SNNX+ySZzhW5r3oV2GHCaRdVFlA9XnGWxW9kZ6Kc6+
	DryelURJAgDt+5bFMISpzCcdDwdsS8xvQYCINYKz62Wijqa48j3VwumjwDlfQLBM
	M1iIvQa7qGrp7SL6EioKCLmQsPa9RuAstPXWsQyHqpgc20bONk8h9AlptMpuSjDt
	tOnv5V+tpXVtWxWbU0lRdjuTaI3SOQJ33LfwdfROSMfRxgWv7mtTzOYtmrPBU2Ji
	PW1iBDxHgMY2bIo1VZD+4ciHsSyBhPZCikLqop55/fL+M8bMu+52Asz0lRTzwfsy
	qCOKgg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd51b8f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 09:16:34 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-530cd3dff25so551971cf.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 01:16:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326194; x=1797930994; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qgvEOA555ajiET3lXf9TVBIXF88VweOGMr5Cgvitpoc=;
        b=Y/8Qtq/EaExhHFgEjLMi5RdiUfH/HzvWlWvX81aVhkhFqePc3srzGYMGhIjO6As1yA
         cJJFz5heGkVfBahnhOpFxBSJuQV9U5Ld9yhed6HUQBA+hTjqsNqtw8c5AL1mYYscmIt/
         5UHALT3ygjWGF18sZHtX6Wjd08OV/aihJ5nIVANhm8iEy5If8bCuNcD1M2TC6KjEY7wj
         EQwy5gcbDh+qEdUPrLPz0pnIkWX4i7fmbyTpEGUyyH/JOMb7BAsM6SmsWesZuvksr8Ap
         UqHY5Q+QiwfwxAym4rAxP21mW052KqyiJ8A1gp4iufXEUt+6Z+lNF5kB6BEtKca7Cgei
         Q2vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326194; x=1797930994;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qgvEOA555ajiET3lXf9TVBIXF88VweOGMr5Cgvitpoc=;
        b=dxeuijxSo1G3QQe3bRkPvH2fT8X3p7peBeH84X/ISht9b6CjQ81hJlOXjPNRFwH7IB
         hBKBJeF/+kXm9ZJpuOKfF1MI6bU3MqwkGXZN4i4ncSy5wqXcVNHoncNQOB/+kIeXfDeH
         sa5XKk7cwrO3OkXVEjvIIDhQz+5L48VoKNQ8SAnmLXgsxvyjoTz3WN0wTXvIrp0fnbkY
         Va1g2lZSjAB3eYBKUflqVuMOckjaWQjSINKWhLZCK6KWsNZOm985lU9Yx5pzqY5YQKuf
         5BeAszj9U7r7Bzd+Rjg3fkknzfGSgY/dfsmR+6VTPy2yrCdvTSH+JSK9OVmmnS0MNycN
         cyDQ==
X-Forwarded-Encrypted: i=1; AL+hErHV75bwQYTgAv00ZD4qMftnZNk3haI9OwHhChx/1UrXZKVQbMxzgZai7ozSGULJM9jAG2cIXPZpom2yOTin@vger.kernel.org
X-Gm-Message-State: APuU4Z9BWy6OGJ8REKxq10WZ169rvPK+cuPkLH95S7u/0BEv+B++lGpI
	885w8IiDyQDjDdLxwciuK9a70olAoVX8V7JRwc4yLyO3P9xJ/yj+Wf2KyO/vzZPW/6Xdjwl7Oo7
	ZgNoyfImS5NrtACQy0uTWwHHAbbw00a1JyuUc99JLNZ5HTp53pwkAwEVhFkdpkmnf4MLx
X-Gm-Gg: AZFdTZcLFsLhobcL/Sa2Z3diuJmLF5igNvPaz3icBLb0eWl6qV5djVqvt3Du6b2CaVP
	ebzh2aO0nCnLdfDgncjl8BR412cMTpkYZV19Hr7Mj6GZYE02gJzIRa9pYhVd7L4Xn8pbSgXlJA4
	Z4J9hD6YVusIrz+XzhagnvLoUbtlEFktN7rDy3w89VA5QVmQKuzWXFwjZxs7JycyK7ZvdpSAB9g
	4l7xgnh8pHv//hxPaPpQjQNZ3/q7y9jnHrPQwInFjoA+XiFxXcri7xqOmAnoB5YdNIAcN0Hutoc
	58ltnnJT1ncEt3fb8vOxIEAqe6fFlsAJjp7NBrRV6Kk3iImKcEz6YvDjlN0Sy6AizipZUO60/tw
	VTZRXMv6q1+a+cqZ7B/Ozad9Hmkii7XzczIEnckWnElvsdrE9YzbVcLmVnLIa5iERDdSFiTU=
X-Received: by 2002:ac8:7655:0:b0:55e:af8b:e726 with SMTP id d75a77b69052e-5603022d7e6mr30159001cf.5.1797326193829;
        Tue, 15 Dec 2026 01:16:33 -0800 (PST)
X-Received: by 2002:ac8:7655:0:b0:55e:af8b:e726 with SMTP id d75a77b69052e-5603022d7e6mr30158641cf.5.1797326193256;
        Tue, 15 Dec 2026 01:16:33 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565791a2c1sm34945466b.85.2026.12.15.01.16.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:16:32 -0800 (PST)
Message-ID: <3ffb1ce7-9785-45a3-9c3f-78f2e6cf0431@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:16:30 +0100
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
Subject: Re: [PATCH v3 1/9] crypto: qce: Limit QCE 6.0.0 BAM FIFOs to 4 KiB
To: Wenjia Zhang <wenjia.zhang@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>,
        Stanimir Varbanov <svarbanov@mm-sol.com>,
        Thara Gopinath <thara.gopinath@linaro.org>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-crypto@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        dmaengine@vger.kernel.org
References: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-0-fba1486dbf2c@oss.qualcomm.com>
 <20261215-codex-qce-dma-bounds-upstream-20261201-v3-1-fba1486dbf2c@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-codex-qce-dma-bounds-upstream-20261201-v3-1-fba1486dbf2c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b210572 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=1rndLUncH06n3UHbdhQA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX5AOsNNHxE+8s
 2l7Ms3VRZ4OudCCU9kevEt3UU8NioYFDbcECcRge6IqtnIpKPi/9UkRoJznzkCBGnvOgkxqBLh8
 HA/Ykvhj5R8HsSghVXrLFZWB7uip8qM7UIb0AC2m6RHuo0XvYGDB328/odZ/gWNU6dXKeWDq9Jn
 CPxeS2v7MWojOZcdTBoTULAxWlK887kDV7DBB+XSvthDCb2azwiToi8FRgM6IrRAlkU+F01916a
 XxHMZ9NiORpFNIB3E2IXmLKbLkH43sXvinZqvOZIMGyAV0nkp/bfSsVo4rWM5UOyV7XN03RqGTr
 GK8URW7F91qCEVRFnzK0dNchevzottM6JWs5w9oDewKNSspcia9XO/RHtpTFHGFB7my0syb19eq
 szBha68TuC5DN7iyj33/22rRSfnUvWiT7bWGb/zeLoLQQrWXOaJmzhNiIXNESBmAGSztszW/t7W
 Z+2IJbZoLuZtSmvbCaw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX73CyKodpXavl
 IK5QVqBaBLQJAi9qSNwtQBYsJYAA2zqleTujZykbkTDnfWzC9fz4vYHNeBlYz0sG9iIA5RDf68C
 gHzCwcgDZsLDpmpm1/xL+i4z5U4Myao=
X-Proofpoint-ORIG-GUID: 5i2Zu78W5iA2xoDMoxs-f4gazcsG49M0
X-Proofpoint-GUID: 5i2Zu78W5iA2xoDMoxs-f4gazcsG49M0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150036

On 12/15/26 2:01 AM, Wenjia Zhang wrote:
> QCE 6.0.0 requires 4 KiB descriptor FIFOs for the QCE BAM pipes.
> Programming the driver's default FIFO size can cause an SMMU fault and
> leave automatic crypto selftests waiting for DMA completion.
> 
> Allow a BAM client to select the descriptor FIFO size before the pipe is
> initialized. Use the configured size for descriptor placement,
> wraparound and consumed-descriptor accounting. Request an intermediate
> interrupt when an explicitly sized ring cannot hold an entire EOT
> transaction, so that the remaining descriptors can be queued.
> 
> Read the crypto IP version while the device is resumed and select 4 KiB
> for QCE 6.0.0, before any pipe is initialized. This also covers Molokai
> without depending on socinfo registration. Retain the existing default
> for other IP versions, including 6.0.1, where the constraint is fixed.
> Reject size changes on an initialized or busy pipe.

LLMs are useful, but what they output should be reviewed.. Please
rewrite the commit message.

Konrad
