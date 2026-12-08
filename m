Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796697174;
	b=f2bW6qiLzgRiySNIyOjdxAJEzw53Qz/NUtpO4jIxoOHQrZftw6lJkVuBJckggBCLt5Y2
	 rvTMM7Nu5G+9hA16UHWJPEDQXxlzbRBKBWyoUUZ0k6w69z397378K3pNe/ezfTBPu9yMn
	 gII8slMWTxLS6MHa2l+gcBOrkYKaIQEHlVbEFQEX10ZJC0QTsf4mm5O30BxRd23XgCFci
	 JST6zHYDsOTjdqLL+0jsL3+Ms4w872cUVsL6lmHQ5aCWT7qy8BzQwKWzhJFlQLPOuxcPM
	 lD1Tt4JhZjrUUgHdxiG9qgqqke61mmZN0H5L7UquQJqlkl/g1jvcdwE6usrd4Zk7a2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697174;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9AjneztVTzdwJMTop1GLTGXfHeYPQB7YlgwFSifTgLY=;
	b=cXpK8WKWGDf/xnG5CRWVIG3FipcG7g1lgGbfKLHi6G0gjcH/QARoCoTz/kRncG8Rkgec
	 IMrbkzvA4+9uvQKdUc3do7QLdx2hGbkBKypLDUO3R/511Ohqglkx0liTCi2ZLCxn64+OA
	 pRfEJbhsXvBF8u7IZmxloK+z4p7dj/x6wgQa65AcpaI5EF5JEkFmyiXslbsyhgrqehgBr
	 FiKa83cJV1AJe+1MoxpRxKuE4DwXjqfceImhDdfjthEgQAn7H7LAgT6S42kTD5dt+CmLH
	 KDmrbiWPbIBwzuN8CgmWvSJ7QKXA0MSUsjbweobZyEHWj7GAEJdqVTHUsEzMWgofaoQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ICeEwAlS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PRqzFhnE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D29A606A336
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 02:32:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D29A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ICeEwAlS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PRqzFhnE
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDPXI420854
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 02:32:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9AjneztVTzdwJMTop1GLTGXfHeYPQB7YlgwFSifTgLY=; b=ICeEwAlSBo0x1UMM
	7YuOZK/C6exXsPcNU99y3xz5eeTFHyHBrVTA3YKnKhw9LqLggBgomj4aY8Iq7H0C
	4qTInf+AuicPLrJNLdKMkw7n70BigDnqeXdnZ0cVau0P0LUFtghjeG3ISDrxqNYk
	i8sHxcfKatVWBCQNYs5s8C3XPuEHExYFOZ39TiyOPmXjee6le1vQqVRfkQzAI0b+
	Odi/ciRQw6Ju52p5dUI79aD2T3Cwjv4oF5EFb7B/r+3jDKgfDzgC/Sa1uTYSTFo7
	faJkAqI4/Ozf4pNBA78dSQYst6v2AnnHG6MquoDRLEqUOaoF9LIYSv502Z/NQbz8
	szoosA==
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com [74.125.224.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtaubw3j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 02:32:52 +0000 (GMT)
Received: by mail-yx1-f70.google.com with SMTP id 956f58d0204a3-67bec5d62ebso6673961d50.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 18:32:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796697172; cv=none;
        d=google.com; s=arc-20260327;
        b=jhXGTs7dubnXm2cs2T6irIVeFneihohHr6OMJPoc5w0A4ezSH13zQ7QPoGxrPzk1mP
         woElHJANx/Yf1PmfYy68V0/DJKz/D9DYM2gaNkkNx3/wseaF+vs3Jd4SpVEKHbJZwaun
         GQAO3f1Q/0tHumk0oSBsS1GPad6zBDvqYKZqwqK4+gJZdz+aQFbQcX96EzsI1lEG2KcB
         6TSbKee7oSPgsrZW4sC6vcrJJYO2LJ+lR2QxXMCLGBn7O358d8dWQZV4yTH+KSNJ1aC3
         I1l8IO7LQV079UnzEmMSCZX9Pp8YIvcpVWhgzB8TUkqcN5ug2KZ4vtH8vdltuzB2592K
         wJHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9AjneztVTzdwJMTop1GLTGXfHeYPQB7YlgwFSifTgLY=;
        fh=EwsOAbx9bvcAceljN90pLm24JGk/qC4hHsLNHiYs+AU=;
        b=q8M2W9IR8GgjPTNQMBBePVunj7nmlifMj30sQm4phJ8x2Nj4kn2YBbdS87b/GRv0Ul
         f36HkMANYAllRdueRdX5AFJWI0EvM/dI58/VC7Xb+Wey6klbeR+DRoIrv+oF+pUEBdIS
         CaTV87KAhwCuxTml8wUVV00pblHO+ftc2gfXiZL6H+Oy/6O84mp6zTjnOExd0+DIDQqn
         9HAdzY45XV0WnVOXT+Nl9FHXr++IuvhcLe4gLyGmyp2fDKl18LlljVyoisAwRHGEsZ86
         Mjdcm5BpJDRSvo84ZKJ29IoGx6v+PzZ1mdasb2wpaLLHq+YuY60KLVzNZ9cq2jh4AEQ4
         NZAg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796697172; x=1797301972; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9AjneztVTzdwJMTop1GLTGXfHeYPQB7YlgwFSifTgLY=;
        b=PRqzFhnE5J/NMtU8Camt4JUxa15trUbDCpZwRxGi9X1536o8bG1eatLJCvmZdha9bc
         HLoC2buSHT45vJPaMTwl6j9aEfHm7stKCTzhSOM6xuElIRb0OyW7HJPJiQYQ8GBfKaHX
         JTX5lq0fDVOPYyGaPhQ329vRv+ZbYU32QiW4mJ1hiYJwPsJ6iZOwZ2VrL2kzjP5nmjrS
         LUnN2bVVK+uspn15wjFf6uwonS1SdaK7TXgB+RQ1JTzlvnpil7zyo8bFvGL6xkClIiOn
         LOM2uAYb8I7u9mtFrim6Xn5Q8Joj2FmXuMNkYID5S1eD6F0a8z+DRt4Qh013USXyQTNn
         DeAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796697172; x=1797301972;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9AjneztVTzdwJMTop1GLTGXfHeYPQB7YlgwFSifTgLY=;
        b=wC6uFhZJTbi/etFf04H4s8JGCCyLggKA0D3pn4S/WmzCKRs1Yh1DjTokRmXW8eOq6S
         w7j3JIeF4dESZt82VEuo3fSu9q1cYfVPrJB7acQwOd0kjtyIUAsu9oxa5DR215ZPOrJk
         JSMq+ZFk2xghK/8wPr6Y0yiSO6zGDbpdhQjyhnjhG2o6VybjZavvvxWx3afet0q6zWy4
         UAqMVHvL2KaxTBmX5+Wvg0Fu0a89c6AiuFuWEH6zqLcVs5zhh2cE+V3QlZHmQ04MEjaO
         ogFTODcgrjibDTdwTEpdp8MW6hjJAw7C1draFuD7Na/C+dG0jfL/vQtqxIiJAop2aiDg
         5YDg==
X-Forwarded-Encrypted: i=1; AL+hErEUsmd7J8dnnYmIpiOy4OJcj9WuIbmbYcPxfo5gDo+c5vf0LBosod6JtP1OA7K0OaTqea9AYC/OY1xS27di@vger.kernel.org
X-Gm-Message-State: AB4q+uH8UcwZQKoj994OoZdchBfcp6RpmOL+7NRBW2dhpgMv/LfyKmnY
	WHjBuTKOME48Wi+PPRlBA5+PLMIziOZejpTNZeRtGpsynV3zO2q0/UOn7FkK+KjnQ/NQmzQ3A2+
	+1+bWQW1/lo/jltv0qVXa6wDha66jppuwKI3mWUbrQjOlEkei8O4KI3cm7NEN/OhBpD5J38JgCn
	9KvAXEH3rWmhujjwNuYvGgv4Se3WaiunGRPUGDb/vfRUo=
X-Gm-Gg: AZFdTZcJO2K0L+pBgF2vDu4aTny6bAPc4lo3i2818lZP7gRI5l3qmn0ltzDVV4aIkfZ
	rmiecaQ5M3a9nOsLtB6E6msIAY1yvwLIlAfA7OJz2b47WPjhznfKsKbv5xTUe+fPKFAL7sGsq31
	LM96ryCGF22h4sE7n5uwpI65Q+NjSoVMooLolqXyijjrVHiziFJ3NaJepmag==
X-Received: by 2002:a05:690e:1508:b0:67d:b0df:9090 with SMTP id 956f58d0204a3-67f7244c606mr4174098d50.93.1796697172054;
        Mon, 07 Dec 2026 18:32:52 -0800 (PST)
X-Received: by 2002:a05:690e:1508:b0:67d:b0df:9090 with SMTP id
 956f58d0204a3-67f7244c606mr4174068d50.93.1796697171507; Mon, 07 Dec 2026
 18:32:51 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-safety_fix-v1-0-ff8edc23f44c@oss.qualcomm.com> <179664591192.3307.9932457537290365759@kernel.org>
In-Reply-To: <179664591192.3307.9932457537290365759@kernel.org>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 10:32:40 +0800
X-Gm-Features: Aa3M54o7-9odkulgQrKmR8C4bFcB42ajkxj267otww2p6vl2XPAup_63B87eITw
Message-ID: <CAPTcHHScMvdevHmj0iRavm3Fs754HLcd41oEJ7rhNJ9EyEtszw@mail.gmail.com>
Subject: Re: [PATCH net 0/2] net: stmmac: Fix regressions from dedicated
 safety IRQ support
To: netdev-bot+sinfo@kernel.org
Cc: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Suraj Jaiswal <quic_jsuraj@quicinc.com>,
        Serge Semin <fancer.lancer@gmail.com>,
        Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
        Clark Williams <clrkwllms@kernel.org>,
        Steven Rostedt <rostedt@goodmis.org>,
        Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org, linux-rt-devel@lists.linux.dev,
        Jianrong Wu <jianrong.wu@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAwOSBTYWx0ZWRfX1CDEqitPA+2s
 a+xWjQM3gb3hkdLrxDh5fRl2SOwmRfHZSfzdYJeCAPdP3PxyCKw/DgHBOmcQnHkbRyRSAKEUfYs
 4HMRlk0k5YWNH71X6Y0OITjihLObqmU=
X-Proofpoint-ORIG-GUID: RPOBMu_wDRnKvHiuYYXgApAk12smLzpO
X-Proofpoint-GUID: RPOBMu_wDRnKvHiuYYXgApAk12smLzpO
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b176c54 cx=c_pps
 a=S/uc88zpIJVNbziUnJ6G4Q==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8 a=5gh2P14Abs8el6nbJ3QA:9
 a=QEXdDO2ut3YA:10 a=nd2WpGr1bMy9NW-iytEl:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAwOSBTYWx0ZWRfXygaLq7g5klwW
 BkHwhHdQvwOK3uRkny9R05eIEUwh3IAZ8ORa5ntmsbcSmC1gAz09jA9HUqPtqC+iVfygcvWA0l8
 9ZJ//9iLsiuWa1CG5Ro8Pj4gHfvRoeqONY0JWECLY87b63EJN+ToWLkKtetAN0COocInkLrwVVY
 XH2lyaYpLWaj6kLLQidhI7yfEKQXb6ov0kxawQRar+nmkJHegPGh6t+p/Xf/P9juXxm7IIJQV4x
 9HKF4QmI0yPDcT3pQMUKzTkLHnOtJi/vVkez73GfM7LvQsm7tr5B20lKp+cUPhca9zU29h6PJ49
 r5UMukz/XkcMW79ezM4JfcmiP6eg0toKqvnfWsTnxn79EdxQZ9VTZzPe8uaG+nezJMuMbnaLByR
 VI0Q8g5b+un1IjYJb8TWu/BgE1Y0al5RK/wa+IbSWGXCSAHQu9XLtXcnyEpcCMhcF38R3YbWzye
 zVTsfitwO8F+u41Y4kg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080009

On Mon, Dec 7, 2026 at 8:18=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrote:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

This change was tested on qualcomm SA8797 soc, the issue is a random
issue, it can be reproduced in 1 out of 500 power cycle loop.
With this fix, 1000 loops passed.

Best Regards,
Hongmei Xu
