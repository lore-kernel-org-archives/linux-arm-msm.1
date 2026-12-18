Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583536;
	b=x87btPWipa+ECES2C0DxE5I0Nt4Abn4Zs1ugdcZYfe4R6surxEMVkfKmn0eDLOe3szBv
	 nLRhP5r5f4VySpGGxxQr21KUKof/+uTKY5m0dr+2jscn3p5DDgOyetcAvyAor/p9zt3f9
	 M+J/DFcFmMms3AQAGIGCpuNsugKOV+/QnkU0HMJOhdLLSm6XOCSUML40gU3L5Zl8K5qZ7
	 hlevv55wtwM1Xf+wjf3J4xTV6n+as6+TZEkHlf/t41lZzfVFti0vmt3YcR4V/fl6rEJZs
	 7BwHPJrseY9IvSH6dAsS8x8G8nzmLI7AtwGeSKhLh4TrV0l1tRB8tbpKIvfHUEZ/rpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583536;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xdOFYysqRhB5ZuIY8ED6ouR3r6d8hZzlk0THJMSPxh8=;
	b=VOWgaVu1h1BUj/G0sqHyRq9BuM8HZ76m3oQ07oMFCxuWXy+NKi873sC7h2Jnwfqd325r
	 M8HFP9FN9v9VoO1eGRgtnyr+THHRmm6XT7/ce4kj3ac7YRPIWngox10gON83sSuCVPIOU
	 VGheeEx77PHPjpiB/FGHbCyWrKRoZ9++CW3HBHY4S6ldn2aK2u0RMPvJiIkhZooL2iFUs
	 Tp5rNkmLZn8R1602KnS0+PRmN6OXqq6VpvJ/mFZlgJ/mfLROpQ+bT5+4zbBVfuibe70Gp
	 OFvtDLS3IYs8gCKkHuxzaTQqbc6hDvXVRt++OYvL6Xk5ALkyBdc4eqSIJ/JdzGx1j9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PZZjO8c8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ICG+/fjf";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15330606A334
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:45:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15330606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PZZjO8c8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ICG+/fjf
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QEgK1472606
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:45:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=xdOFYysqRhB5ZuIY8ED6ouR3
	r6d8hZzlk0THJMSPxh8=; b=PZZjO8c8AoBbLsM2yT5PPIq41XAf8+esrR/p1njA
	oz/W8WuKmL7sRydRko7jPS8dWPgwhQD32e0OmGmnf6xJFhOV7Td/Jdnn5VLFvwOd
	fQydAcO65mw63WT+olFKDBbaxtejFEPKNSWvFOxSCA9gFeyQYZngEgD38wT5KH/k
	ywE7O27z9yfrhai6EpgEfwZzExBYxx478qKf429ULV1Dr02ej7EgHKmtmHbTeoOA
	4BczHZO2AW5isuSUwj1+gUwkNsXW9sN4gkmzLGUEp8KyKME7d9fdcbs4Puaj8hVS
	LeKa53A2tLSjvuN3a9xIXn9nZIq+XOpUq/rhEQQjgxJbQQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum59dhy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:45:35 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94e09c4d687so306265685a.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 00:45:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797583534; x=1798188334; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xdOFYysqRhB5ZuIY8ED6ouR3r6d8hZzlk0THJMSPxh8=;
        b=ICG+/fjf71MQhilpT9FGwUEea04rgFz4MI58fs8hAlSc44B13pMRWNgXhq2Zvv4ZBH
         GEYE7SflCyhDDATzM34BxiA//vdtM5J+i75RXP8G8AIZddZaVWHf5xfaAFKZbgoNx8BG
         QJHg467XJv9T2H5+PIkQpoYTFqk8jRZFscYlme9ZmBHDP1pRm6lNT2IEuKoHqPqM4Q/g
         HSguN/v/kZOOLc3nIL+XQ5ZjirpGwKiCNyMqovDCCdRsVjvm8gQgeW1erhMyOrLzykvQ
         AkekXhSirY4jUYu9WyuwPb+2xwtNtXGWp+LZ9U6rIkroXFDo97+spNw6xjFltY8qtuQD
         nICg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797583534; x=1798188334;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xdOFYysqRhB5ZuIY8ED6ouR3r6d8hZzlk0THJMSPxh8=;
        b=EhIwpfWC/SopCkwkk2Iq9cnGXfthew3WC/89UOjpnXjKvrtNlIPY3V20TrV+Cehv8f
         eC0IGz9XTKASiw3zfB+e5JWwZRrfnV/nnJQa4zuR1FT+Ri69GR28wIaRtHRtt+O6s/yb
         0x2F63ZzJRLr3vIWnesvDrzujEDeBPBM53Z5uWeT4DUHYfwdc90dqEQN9Y2oSXi57c0x
         eWLPVdg0PTHLMuIKDHs4qWrhBWd11FQvanPi+VAK4sNnBWgm5znjXwVSXEwT0f1oNPUk
         KVrHuEXArneP2psYzmECjkjzj36ssqSvhQwsYb/xx8MkptimGvtpBGlFseECKQU4P0y5
         762w==
X-Forwarded-Encrypted: i=1; AL+hErHnyu/rTfnWfBp766wH0dWdqWWx+uuE+nQYfh093xUi+QuWaXj2DQqMvtBNAt52SH9wkB9Hek/gzZ+lTGdJ@vger.kernel.org
X-Gm-Message-State: AB4q+uE5BIwsoH+0pZ1DcDsoTqxTLAhAMPqUU64vTmF5SVWwsYkAC0IH
	DsAC43Fje5f5juclGa0Pd5x+wK9EL0yxKWqg2hEGYh4amnPYAGb2e6iBojMNNc3YtcK26Xklr5q
	1mPFkqDBaw4BL8SVqE4jBXNLr50GNiiEZBcwHtG4k2qs+RCG8wI3+PerNsr7aRO3cTwuh
X-Gm-Gg: AZFdTZc99GyCA2ee0ZmOdi0vQFhuyHPLAyWro3gYE0j5cT0yGIP9646/FWG5JJxhPYO
	Jr373aRjCy8TLRPrhbtB8fsW/xZ/u0syOIacjNwaNP76oQo82XCJqh/A83v+p2UqvsdVRrSXxug
	D037qTAdK/VB9nS13UfOvEsA+bu0PikK+XrQgQTRrvk9aREHJpywH5e7UooBe959n2UUPAfYGuq
	b6VjnX/1RoTPzLEpl7I4RkNvEEmHlw5fRePp1Ukmz5tQ0fbRmvJUCEnZr9GE1i1z87/jTgPBoKO
	NQ7KVXSRvwzWnqObEjz+dwP00yuZs1GU2jEyAkbYdnZYZWi3X71dDi1a7z6YWnc7dymWLrdVJfp
	rzgCg9gYbC6siueMWI6DCv5tPLxA3Xwdeoiackv/u3Cr3XOInympwF1UA9/79iPW+C9PUq20RQl
	A=
X-Received: by 2002:a05:620a:410f:b0:94c:b39d:f711 with SMTP id af79cd13be357-94f11149e12mr930566885a.27.1797583534113;
        Fri, 18 Dec 2026 00:45:34 -0800 (PST)
X-Received: by 2002:a05:620a:410f:b0:94c:b39d:f711 with SMTP id af79cd13be357-94f11149e12mr930562985a.27.1797583533546;
        Fri, 18 Dec 2026 00:45:33 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eade3d8b76sm15559394f8f.2.2026.12.18.00.45.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:45:32 -0800 (PST)
Date: Fri, 18 Dec 2026 10:45:31 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Alexandre Rapaille <arapaille@atlr-engineering.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, linux-kernel@vger.kernel.org,
        Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] soc: qcom: smem: map the RPM message RAM as Device memory
Message-ID: <3oe5t7urlxamsnj66jdsrqpihyu7dk3zldctrng66rgteoc65x@kcklavhutmpy>
References: <20261218-smem-msgram-device-v1-1-7866eb6a692d@atlr-engineering.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-smem-msgram-device-v1-1-7866eb6a692d@atlr-engineering.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNCBTYWx0ZWRfXwXzKsVayBu7F
 t55VajEi+cHagXRAR5kx3jgRF8qtLoy4K+kLyCucQUjKEdwX9W1wjm1w7aupqj/qgHOPo+yiBE3
 ZpufNyrRQB3OZ1gWdRgqGinzQAZ7tnpxtzARAecMIZaiFBMN5gLymJJnjRhca8Y+sWO+98f4ziL
 M0XGKDrpiSuzqICWci0Id0FCe6yqXHmGwyJEFn6tsanldLBeSi0OBGSKWY10rOqy83aCYClqHWj
 A2L4Clnw1P0gN4SjCl8Jnl1Ege+lXl8Njw9Zqz5xWOl/KeNDbNeugstP9wyE/sRGBtuLGVRGcWT
 KMZuZN7rkge1STN2nXrJxmnKdv2WD3kL5a3nwyOuKn5os4cUCbeFSq/cnRm5PY5C0Ca9WEJQk3c
 wIb6f7s+9yZ7/4AIm0LT6h+k5pBZa4TkM3poGxpY3OeFfwn47ep4ShUAY1zIWcc3WydjLED1Ffb
 lMHlKwh6H1pfw/Dqxog==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNCBTYWx0ZWRfX3BuRPimfPXzX
 GQtZMRb6s444PEVKd3ICKBNtFLfOuvtx8fRsyk3YwV3B5X1lKE05c/JyWpIbbsEOF6DM5rkbigB
 D7qq0U7MuqUuYd8ZoB8nbTMDFUVOjGo=
X-Proofpoint-ORIG-GUID: OII4Ev6qGQHIRgJUB2j359ohLcOmM6aY
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b24f2af cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=Knk3v0qlAAAA:8 a=EUspDBNiAAAA:8 a=_KEQbTRoUv9WFLgnu0YA:9
 a=CjuIK1q_8ugA:10 a=zZCYzV9kfG8A:10 a=NFOGd7dJGGMPyQGDc5-O:22
 a=L2g3GqtBoyQv0ocsUjqh:22
X-Proofpoint-GUID: OII4Ev6qGQHIRgJUB2j359ohLcOmM6aY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180034

On 26-12-18 08:20:01, Alexandre Rapaille wrote:
> The RPM message RAM (qcom,rpm-msg-ram) has been mapped write-combined
> like main SMEM since afd356dfb3a4. On msm8974 an APPS access to it can
> hang right after the RPM acks a request that woke it from sleep, and the
> SoC warm-resets through PS_HOLD without an oops.
> 
> Map it as Device memory, like glink-rpm, rpm-master-stats and the MPM
> irqchip already do. Main SMEM stays write-combined.
> 
> On a Fairphone 2 driving two RPM regulators back to back, linux-next
> reset within 3 minutes; with this patch it ran 13.6 h without a reset.
> 
> Fixes: afd356dfb3a4 ("soc: qcom: smem: Use write-combine remap for SMEM")
> Cc: stable@vger.kernel.org
> Signed-off-by: Alexandre Rapaille <arapaille@atlr-engineering.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
