Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001648;
	b=2C+Bwfass5WrTz5PGEHmzyh+OzQrHYzOzd3mpZ/lzgooV/IWZr6E6DL3nQBwCxyqFHeQ
	 +0fGQN+mnmExkbPRg1KBQKD3b4I6+4uvG232JReTvr+SzNTr0ZzmEznxzCKpUd6o+5/oo
	 yWcLkPRGVfZCV0+F9QLd5rRnN1CQi4BBhcQZpjOZ2D6OULIY0vLe433BOYjECQdgcA8cP
	 B1EahmL3uog/0Au3n1KsE7jWFJkaj2YkttEYgCC08g6hKuvJ1d/JdJrSMW5UxCEAJ0Lp8
	 B7HVT+fjLXqCGnfoA3xyQLF8PRFPtMpBtv8BvLLd+90BRnswDRuqi3KRX3qloJNCSIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001648;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7xCBkHYqO6kJKJ1t+g7cyuZj56umEFSKQuEuo6up9d4=;
	b=K9+M2mztD8FiFU6DsV6iZmDuuW8Al3lrDKvecde952efK2CeTVg2E2nOtAEEw5H7Bd+r
	 vxV/4/XbKBdNs3WnTaiLGT0H2+cy1BJGThuDIcmNNiQZvV5dVOiB6LNV3zGBqyAUCJFa7
	 V8C5kwwlwDeQclNuCYRkr4hCqYZIeU4WGF9jvX/tDPwSLcaF26KRILAntGYIh1uMs8wWs
	 ohZgBX5IVp9T8aC2c5hr/Y0s3osj2O0xTu2hA6VetBLIxwxlvUBp+rJv5B0/nCuB3/uG5
	 FD1j6p0oRHZboa90xaSRPxeOZuHPoCMTwk+Xl0O2lFeEjeXDe9Z1oYNAOdA0Qz8Y2nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mxupE4Qy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HoIsjqRm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9666606A329
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 15:07:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9666606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mxupE4Qy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HoIsjqRm
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvUhs3775333
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 15:07:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7xCBkHYqO6kJKJ1t+g7cyuZj56umEFSKQuEuo6up9d4=; b=mxupE4QyNUZNLn1U
	P6hwCpbA+thoDdMyLSK86vSw9B/YASPBgIpZiVdqYjwOgbHwKlTcoN9g+/fBwHcc
	xZZYwVyhT39H6cZum6L2puG505/8K8Xf7x66WvsE1sZptKDm+wDUL3uPCz2uT+YX
	GEvhZKybfFtyzVDafGAw895pj6jdGc7I/Jfh5JvAKozJXT6lSn+aWxAOpIc6BFJu
	6YGz6is3VXBcrfBdWzZMSoYDuZGZRLqb+WJH/kF5W8kpTpVtz/JjKANEEMK1wwnp
	fDyID3AxpdjlMF8MyjrSeT/FLg7CyVybb8uGbQfitBXHNyAL6crxB2IPaHNk7Eok
	nf8p/g==
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw3fhn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 15:07:26 +0000 (GMT)
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-5734c551a7aso58084b6e.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 07:07:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797001646; x=1797606446; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7xCBkHYqO6kJKJ1t+g7cyuZj56umEFSKQuEuo6up9d4=;
        b=HoIsjqRmn1sQe0PZ7HrIlCrPxtlkFFcgmH7yLUDLO2wC/kAz6GJMNrdiWLOygBLBFw
         9bX2bckWV1am/mIY2dk5le7d0i5ulpzvaKwfyMe6oV7Py0/usg0cSCgIKH1pGhBPNoDz
         6LE3hdwfwWj0uvCg6Vrke//5nnY3Dt8aes4HNp0z2wS09CnV/n/O7/Ur8o7cw9MfxUZI
         PDGjCO5Tl9ihKGIYMurucWJ579FX4zmR0d09OPj3JkTW1vN9owMopHYT974rvshJc9+k
         ijW2qtzz5NxXuS003736mB+i14vvOJWU/Gau1a4ArHbOlqUtkXZNtrdBVHUki7e75Esb
         jB5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001646; x=1797606446;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7xCBkHYqO6kJKJ1t+g7cyuZj56umEFSKQuEuo6up9d4=;
        b=X+pPWijQqplz/CN37MEQTZYGK0ncHYJaEJxeAkNbk6YebroV5KqzJcs3F4tKb/OrsW
         hRkd7iIt7kxKOKp+D2J1r2fPiJI2fsWU/EoGrmUt8OPDKN+JtQXxGXfNInO89XqhvK/H
         X2wXROCQV+VqY4VSLfro+RGOb1FGE0l2uz4CHH0sS1/q2TjbEErlabtH0uhs1WzXGEgd
         rS8N4wckFdPg3yRju0/huAP/0+qPE9D2SFUZHmYcoV1yWcdW0h+0YAP8EAFfp4Vs9Ng7
         M0pGln8gVeC4chF7K4lF4DxjsY/6Y6bpL/EmX+SfM3BQ7nEiXyr6QoMnOZJw780qc/ir
         2BQw==
X-Forwarded-Encrypted: i=1; AL+hErFehrIbOPWEArVtodPd92EIP8D3MUvTjNArloJ9N2NW2Q8AeK6vTMAnK4joryTrQVZL+n8BXUq/6ZdQvbtj@vger.kernel.org
X-Gm-Message-State: APuU4Z/8GxSxBT0ghVpRWKN3mSngapU7Jm/A5krt7+bhvQU2c8Ifskjv
	jobX7eTtn9qp7n4kYlkEwtuGxYI7Q3whwg2bns1wNBP9hmtERmXGDqp2S3B3BT2wJuymY/fYhEb
	DkL0hgZKJzX9aNd7p9OWmihZNrK2/r9vj78qFbMLPSk7/UlcreKxLPGCdK+qRtwRGG/j8
X-Gm-Gg: AZFdTZdbFTCZ6RtfVnTP6XImq3OkpQ1uo5GQRZY2oNC+5ORtFWZfwzhEljlJ88ggu/r
	5liA3mNS7rUltQ5kbyEHlnRVW8EHy48WQytpjFw2BBJB/oKfO0v7zmH5FwkrVfNX3k06aUNWdGA
	xZ1PnX6cguJtZjJPmYTYpXyCRwqbvjcPeh7AceAOWDb2MDHMLXkRJJ0qCfgOLfMWYkGHzZVxDMc
	7gGLCjJR57tIdZUMtMNde3dt87Bye/kcMTdhbYNqa6ej0rv8NW7gSzWwG5Tdh/U9rHDi37QT5ph
	iB17tr6fVR6fsHFSu6EM2uL6v70/vCUyra/7751wRSFH+ISMBHh/3qX40R4i/EVM9PWq7OM1VLT
	nHNNGBCTquMfEVsIK5c+R5WawHN6Nho1NYW62n8NmudiMB/pnPKYzr4m+7yng2ZFpX4IqOJo=
X-Received: by 2002:a05:6808:3d87:b0:572:f9ab:c2c5 with SMTP id 5614622812f47-57fc624658amr4030512b6e.4.1797001646062;
        Fri, 11 Dec 2026 07:07:26 -0800 (PST)
X-Received: by 2002:a05:6808:3d87:b0:572:f9ab:c2c5 with SMTP id 5614622812f47-57fc624658amr4030450b6e.4.1797001645464;
        Fri, 11 Dec 2026 07:07:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0995022sm90535666b.31.2026.12.11.07.07.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 07:07:24 -0800 (PST)
Message-ID: <5a3b9e77-6597-43dc-8e89-4d039333149b@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:07:22 +0100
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
Subject: Re: [PATCH v2] remoteproc: qcom: pas: Request stop before tearing
 down GLINK and SMD
To: Jure Rebernik <jure.rebernik@luxonis.com>, andersson@kernel.org,
        mathieu.poirier@linaro.org
Cc: mukesh.ojha@oss.qualcomm.com, val@packett.cool,
        linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261126124207.2665762-1-jure.rebernik@luxonis.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126124207.2665762-1-jure.rebernik@luxonis.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MCBTYWx0ZWRfX3scQfY2AeKKM
 TSGELOlx0GOTk5mduaEn9qBBMlqw2YBPCg0KFL8Mq4vT7HYeSq2f3OBa3GkPYxyVj7r8BUL0opJ
 pDyjC5AJpriHbWi5oszjUB0UJf45lHfxBpMVFUZEbNwASHxDN6yuOxKTNfR9cj+cgqmvbCsSfxS
 jSSp59bf1UIXEhCUBOjAszohnubabNF756fniGnxgulBRUYrNrS+6cg7lyUioGGkwGBpK9+IKlo
 5EOHscYT8ND0aDovtlAl8pV1e+LjTxAgGZMwhWKV1GJijJIoOg2ZKIbeZhIAXHuMZVNwDh7mevW
 BC9KAk5MjJTrJuRNK+5H22be4N7xJ4cVFTrBRU8rYXSvH8lLHABmY33z4vCV6MhHiipfeQz6haU
 yUF/zU3u8hjwugW7A29cVnmstyY7O+A16XYkEh6psbhhz743nSAdI4McE3IepzqpHkGyosJuRBy
 9JstIzyO0NHSDtAQg8w==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1c11ae cx=c_pps
 a=yymyAM/LQ7lj/HqAiIiKTw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=AJ81uizOjVZtwfvo78EA:9 a=QEXdDO2ut3YA:10
 a=efpaJB4zofY2dbm2aIRb:22
X-Proofpoint-ORIG-GUID: y7rHKHnI5UWZCIb5lbtS8W49LepXprg5
X-Proofpoint-GUID: y7rHKHnI5UWZCIb5lbtS8W49LepXprg5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MCBTYWx0ZWRfXyn/HUnrnpm2t
 uvWmjM43q5kzrJ8gH0wZ/JzXuCOxwr4dVHcsM5f3s9SUJ9pQaMJ0kBC7GNaf3k4olNs42XN1/8q
 hmxxVj/OWwNPdbqTMKdcTB+MGgzH9bk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110060

On 11/26/26 1:42 PM, Jure Rebernik wrote:
> On QCS8550, a crash of the ADSP that the host reports, for example
> through the remoteproc debugfs crash file, can reset the whole SoC
> instead of restarting the ADSP. On two QCS8550-based boards, crashing
> the ADSP about 4.5 seconds after it had started reset the SoC in 19 of
> 42 tries. The system stopped right after the recovery started, nothing
> more was logged, and the SoC was reset 6 to 7 seconds later.

I believe this is correct.. and a number of my agents believe so
as well..

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
