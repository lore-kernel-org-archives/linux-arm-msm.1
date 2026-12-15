Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350487;
	b=vTLiGx/1X6w/1Nkp5BPCWj2YAgGJ0AJ4vZ1Cn20efxy8Kb79/+rSsru+92V6Yf51339v
	 HcrCgBq41SfXQWQ/V73rWMpwiCMeLlgoOBs/x4yeBS6Jm3fvGic7x2ZYa1OAbtb1fqcn7
	 OkKtiHB62jT8QzTbLuKmlR3MYITFng00gTYq0PtvLaWcQLurIY3zbu/juSpn6Cod6ctAJ
	 AAbk7GYoaBath2alg5tAg3SX3P3ddbE4qpNpnF8GrnECCVHPBQ14+RA+MipJ5WDgVgoDf
	 nsVxHKNKV9GKA4keCKx02FLIsbTtPUdImB2yHcP6xRLDOlZY6BcaS4IyQrUIx03r4lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350487;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RsX5I5WH01aygnXcbdN1IydgaBbZLs47kJUGVszt3ZM=;
	b=xmTZwGuj/UlkzxTN2121IlkXrKQ6WaazC7iFhdDITHphBqdB+/+qzAVwR7JVcHat48BP
	 quloH51G4i9WmBw/4z1fk3RpMtmvSvRtleAp5xYx5nGEBkA/B07RkSvPsfQun7mmm5zdc
	 /cuOrej3mcHSgrYawpm8vhwM6G6rwCsUSbV1fsw2cmpsbqac+NYAUyCK6gTc0NiO6lNuu
	 Otb6s0a2UgdoqRleMXwkpshIXIhLJ4UR0ITgc0pzi0r0jHKXRmVgRHXF0zO85VuNAms/6
	 ateZKJlwmxjYYeZvQQWzGa0H3kDQaZ2gPo6rA2gIJcqWJvnY1zX2x6c6K5NOROeEcNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lCJ2NKxn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SdfxV9ZN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CD70606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:01:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CD70606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lCJ2NKxn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SdfxV9ZN
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1Zul1263478
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:01:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RsX5I5WH01aygnXcbdN1IydgaBbZLs47kJUGVszt3ZM=; b=lCJ2NKxndZiYFHJQ
	G8pTq3BQIh2V6YqXMrjOPVCrKQdvOyzgc7TZ/gvatYHtbZIZaT/ZH9cTH99GMV+f
	Vvd2tqUQDhuuN6u3hJArIKqkDs2CfzhvR/Vlo4IpFsj0R30EkXgK5gaHObYj++F8
	YpNxHAmzi17zf5faDd0P7mVay0KQlp52Fdi0bKQUywJaY0iCMkJCtoMi4sKvldqT
	Yk+CPg+YHE+J15U03kXIQR+IcRbW7x/BW5pY/D8oMkZef4ZlrfNWnZnC8TlAv4Y9
	jkb8vQR0YnQeOKGUO3UfHQ8HJMh36B1zOSTftJfLAVpP6aJZ1uZmSj6Cc073txv7
	hu4KTQ==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf3p34-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:01:07 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7cc450e6e1aso33509137.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:01:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797350467; x=1797955267; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RsX5I5WH01aygnXcbdN1IydgaBbZLs47kJUGVszt3ZM=;
        b=SdfxV9ZNEbxo+3IOGdoI2kahb4/bVMnzWtFTIVcwonrMDwPyxaj8Rb9skfoMtn03Wu
         qdUXTJXDmSqIlQrnWVRKTrBdxrUUipjnwRP9wTM4BBqXS3OIFhn5oKJI823Orm0Keu/R
         4rbUXh6T6Wg9FO9/RCQQf4eLtY839bqHgxgOpaykgIFn++Etni0Ny1YLiQhYhANDMQXZ
         4eB5JoU1JdDLWkT2KwBuSWw+0BU1Z720VHeRCo0TQxT7s7V0vdwoVMAgo5G3xcuJY/pK
         oM5tEsxevAcnqBwneAcZmr05SrrcipWoLL0Nv/IGZwWVQJ4I1yw0NEvQTez4x4y3d6MK
         kSbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350467; x=1797955267;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RsX5I5WH01aygnXcbdN1IydgaBbZLs47kJUGVszt3ZM=;
        b=0sAZaBC80xM7VWBK2G7zVB4RYk3xMCf2dkTm3H40SQ0hrUhPIqPJNdpa3DxfuXZDlI
         HwnJwrY96CGj9b2krr6U3nVO+3gR5NxBcu12e7m03BpqM2G6NbZzZi2sSXnOu9fTroCe
         NH88JCVW+qdIDhwteMz3gAGbYAOEXqOvhRjdezNk5FQIepO1MD1BqN4SpnNO/XpsbWYj
         4JDkb9+oQwLkdZnucRJOmuBLugomzLEFubuwO6B/U9o6iQndXnbneyc47Jv8fJTaBM/M
         oDCBp/IGCefKnMnoAWfFCU3ZwMr+YNy8SflGT8+RKhjdFr6AHjc/dmhyVdjaWeayq2SG
         MC7A==
X-Forwarded-Encrypted: i=1; AL+hErFH8IS4YNtKKliLFy24QaoMwGY25EbUK2pBDULUUsKgl1+we5GN98W1d05DhTGGKSmfkiFwvPn/SdQXXjFG@vger.kernel.org
X-Gm-Message-State: AB4q+uEJO4Hdk2WZqpcBJtWnDps0jcLpsPSK+BFybM1YaviaWKNjy/Un
	+4+9SKlhyYBA7XPa96j4qNTLCpc+UQzQ+peFnCEdHbU1Y02rgsjkiyLVSgj1Du1ib9KPEpQ/F7t
	JHKtdUirXKSxpbHjdA+Up0mawLR2iVkZsIVB3jEJXiofIg2hWqhcElQFqQjr6MxqZYQjwVn1HYP
	ln
X-Gm-Gg: AZFdTZdCc4uldpCEUWTe0BtLtKs3Cf3+KDPiiZXvT/kDwRROvOFYH7W8GX8EJcya1fG
	vIqFxjwRUcNZuZ/LL1ptSzGeL+42SsktqA0R26LtNcl0hAqqdDKYI4JSBlMclRVlb2q3KKaRSaQ
	rPyEQghIjg1oi6RSKqqq7AVuASLE/+GOMB6lkdefWFdzJApcE5wvCvpBVd0D62bI9PafHfPgvme
	0lU3LJgVDpi1ZxmABRS7ZltIAGJyIfShMKGP6U/rl3iTxAXSrf43YInCfvXMkUGCTbSJ3d3DUVP
	rvrwoxq+p9HlaYGxwfIBr5WVUxBy04dTfnw4Muww+eRDa29sv6dhGHinL2BJHSplhDW9p8yvwlP
	6hjmCXxprAQBh7apc+aSsZkrBa2HroyaEbhQiWm/GK38n6t+xXov9+Vq1DTTf2qnuiedf9tI=
X-Received: by 2002:a05:6102:a20f:10b0:7db:3a85:7ce0 with SMTP id ada2fe7eead31-7dbbf341aedmr1067923137.3.1797350466673;
        Tue, 15 Dec 2026 08:01:06 -0800 (PST)
X-Received: by 2002:a05:6102:a20f:10b0:7db:3a85:7ce0 with SMTP id ada2fe7eead31-7dbbf341aedmr1067591137.3.1797350464563;
        Tue, 15 Dec 2026 08:01:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805f0f282sm854189a12.23.2026.12.15.08.01.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 08:01:03 -0800 (PST)
Message-ID: <a7a6f38c-17cb-4ac7-a54d-ce2b8baf4d7d@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:01:01 +0100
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
Subject: Re: [PATCH] soc: qcom: wcnss_ctrl: validate packet length before
 reading header
To: Juntao Hu <hujt25@mail2.sysu.edu.cn>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261215155957.95877-1-hujt25@mail2.sysu.edu.cn>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215155957.95877-1-hujt25@mail2.sysu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b216443 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=o_oXbkabq4FJkw2IoRIA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-GUID: oScLb9Lo-Z_rj8Cxd9koTuVy_IGPsj-R
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MyBTYWx0ZWRfX+43baXbYLXfr
 BXm2csphIWJC2QCS8pYAiKt24eA277zhb9CEFHS5I8HKYwIUhpkT/l5getiXYuKEiyLgkI8IKNJ
 1V/kscVB6rQcInKRuezQzudzEdhhxY76+KQd7VfOH38pgfuOth0p3kpvKgCXeHuxAHhzHydbwyU
 VI0x+WjSxJVhhbR8DxE/+ChZjc4Km432ClSuhBIdXb6g76t3xZpSQmtkSij/JVAVI8SA49zFxfK
 l/6QpfPG5lrFFfz+5hxsmWikG5cXCITpeUt4RNI4o76xCUD/8LzE67uMuAt7DVs6Xav1EpjOjqk
 Xf9UJOZfwKyxH5ya85yNZiYMEPN0bSL2u9jLwH7XVuKzhQWISIVrBkUJ3OAYVgpWVdT6CdcnFaw
 YVizgaNSAf7FaUGads+QXO+b5tke5bcZOUQZGxrZrfXlLKzpO0OjMaD2FXR7d8DZc6fJWmqpBxw
 0MFUHAcu3VNp8yoLG1Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MyBTYWx0ZWRfX3mJhtvO429wr
 hne9rVttcHQGq0xERFJaoCGE5gwZgh1sJjkD77ex5tIFu/esLYY+l+wNpsOjP7E3esHq2oGFl0g
 4Jwp9HrVH2iKAREbW1bQONlIxatJF8o=
X-Proofpoint-ORIG-GUID: oScLb9Lo-Z_rj8Cxd9koTuVy_IGPsj-R
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150063

On 12/15/26 4:59 PM, Juntao Hu wrote:
> In wcnss_ctrl_smd_callback(), hdr->type is dereferenced before verifying
> that the incoming RPMsg buffer contains at least sizeof(*hdr) bytes. A
> truncated packet from the remote WCNSS coprocessor causes a slab
> out-of-bounds read.
> 
> Return -EINVAL if count is smaller than sizeof(*hdr).
> 
> Fixes: ea7a1f275cf0 ("soc: qcom: Introduce WCNSS_CTRL SMD client")
> Cc: stable@vger.kernel.org
> Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
> ---

Someone else sent a patch like this the other week already

Konrad
