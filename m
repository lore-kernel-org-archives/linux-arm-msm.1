Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003288;
	b=Hr+sxZH3ImErtqcuiUA/dh39SyZmgQF8Wo0DhyX++w6voRvX2A51/DBNNvmGQ7BQUb+j
	 cgCpNQZbY0tZDcXPtN6dwhRKI2NTgnk1x9C3Botyws9Xrm6EikUvZAjwZYGsoGS7F2Vcc
	 O8ANL3HJqTzoyMuEgzLs0xoSgWmMiJeykcXKti2sZIXS2MKeVWGRPGG8nTFadHVtp4kfD
	 Pu9xs81gcT9fVd3hy9iLRaqjzlF+hUknx8ILp6dayUYt6vWjoq6wLHphwjlRjnPN14kzD
	 4cVCROXg3YWzveJitvwM3YTmoxpJvg8/S1tuMAl9I/T7Z8sp5QU/suSovyAvQswq9Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003288;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=p2NSKQliXQdsGvlnP7cn01Ym7VkN8dIs9cRR09i82dA=;
	b=FDc9XPUKcAM9iFldZKSCNkYVbWnuqd+9D9T0xSoSZMHqq0LlZt0dY1gAwpOegADEBHVK
	 LUVCKkwFzy19FlODeExssh9V6y5lTK0JnQAWNj7hTf20d9z2v+07d8oJOxogv1yjgmA2n
	 BUDw87upht8MUEf/jaHLeAvAvAWRppksM1177CYFYU4TRtII6o7mEZT+iRovgLIAYCTiL
	 /Tvpjrvf+TYmuMwlFrQX6WEv/sgdFlUTc+VlcHIPmGeT50A2QfFrYMnhqV9LclxG6M/bW
	 iCarfsSC9wMymsr5J3x1ITZ059RkSTGxlVlMUH2M2Q5DQjmmti/qspEw5wkQj1Exg0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VPIusHvK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RTLwoi6e;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54827606A327
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 15:34:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54827606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VPIusHvK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RTLwoi6e
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvflr3932271
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 15:34:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=p2NSKQliXQd
	sGvlnP7cn01Ym7VkN8dIs9cRR09i82dA=; b=VPIusHvKKf4unbyzoMs6DjBK5vS
	7wbzK4PnBtktM/Z1QOPWgLYf5KTlsQetI5XEXS+Zc42dILMtMKCNJ70TJPRvRQ5Q
	FgO7IwRpxcI5gR47Sc1drTUbt6YQ3MMArMKRfmXinVjmmkWXf8GO+FsNmWvOASmu
	Dsp+ONp1VArWPJ77w6tikbZtLX8LsbW8nQPrdAp4moTh+eMKjWC8s421jSOnRbjn
	2QB2ql1wEjrIEynnyZb5IlzondjD5LX/gOrnP4nmHGKp/RAFh10Yr1SlSSiU2Sl/
	MNhpJVlUjGW7FU011X4LhS4c45QoQnr0fnYp7m/VY83k47LOPTRqqBS2SGg==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgkd7r4h5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 15:34:46 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce0f6cf2a01so811462a12.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 07:34:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797003286; x=1797608086; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p2NSKQliXQdsGvlnP7cn01Ym7VkN8dIs9cRR09i82dA=;
        b=RTLwoi6eSJFXXh5hLB+spHN6rEvrWKQdKvKO6JSyFo2OxbqjhMh/5UZP4TqNW1rFlU
         rLJ5YC1ah6JHBKV/KFdP3aQoy3Z8+50giGOZIALQCXugMkHtyrv5dYqOtD5UK2fAQVZb
         EmgnKrr5JHeCfSjPRFUJyn9mCaYeXihaUDLe1//M3FKy3DIePoEIGhBIqS8lG4CqCq5I
         0rkyOpRdsiIWs5pFDhTY2KcoSHUfbb+Xs8TMGR7JgxzA0LRGV0rohERe8tnzHET7z+pV
         Utcpn5oeUgNRLjyS0Vr8vN9h3RRawZI8D87gSmrCZeNQ605yNgn0vKifjCUs5Xyb7gt5
         H2cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003286; x=1797608086;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p2NSKQliXQdsGvlnP7cn01Ym7VkN8dIs9cRR09i82dA=;
        b=xKOJYAIYoCbeCZVROHsLJS1Z+iwA40qVQa2kQuXgWHcSgj+6Srzjk1OFMl5t3EP1PA
         4uik8nXN8aMEefvG2HG6K86oScz90OSvo2pzpX74xRY6JQfjbqDk55EUEKtmjS84t62D
         IIsci+IfY5raT2KAxUoGB82Mq5VntJxPYzBifGmP3ZMkmgpJoYayoLRcOWIhaAkYu3VY
         J12ujVaWhx3Sabw0r8QJ1sm0tPOeTMbVZc1nlqsmRoj5X9gD576R9hoyZZSTYvjgw4vK
         +Jfm7Kx0W4oQ8pXbDIhfY336Y1blllIB6cDYQg9efe1p5Fl4cYAbvNboZcByjKaBzXM9
         kSQw==
X-Gm-Message-State: APuU4Z8AZsqd/pQ7R8bD56SBJnahl9g9s3UfbEaQNNF3ZvXRtH/eikzO
	EYnS9f1W/theJQ7QkFmmnzppsxjUsaBoFPQqLrfDXOHIOr9jUB5MRJwdSrxbcV8/hsPNDZYHhrO
	VAIQeQRmJuev381t+rVaJSbw82G3SSiNBL+deDzf1uDOivRPt2sysOw2TlQcF9lvM+bDM
X-Gm-Gg: AZFdTZd3yvQhrh3W7BgvU3uBgS5KZsrNsHM25lRT7RfFAHLQGt/yx06hvQ2N3SrNC5I
	zjLdlgpab5PM4p8B3nlZGLzQMxWmZF25rtbTiLmaN0mrJOidItUd+N+aSm9G5whirlq13BunRJX
	GKU967Y5bSJmDbtPqJ66x67YyaBCJXvgGvntWSuXVUd1q++fGTKclBQeLSB5rS7xCIhrVOEN411
	tV58MbT2nrp1Zyfg1eJzzZ+ATj0WvvJkc4x7HhQU8H6ZA6L+JX6PRoxyt3GttnsGS4YRAsm2v5r
	2EzCcN3YSrQKWSKmkwMGxWt7aCk1OLbYYbbEAgwBdUOTRyNIN7H0oSgfrTLrAzyJghY0IlU7yTt
	BXrXA0GNzKBHVErZ24ftXJWqP/qWZwMNsHUI2NYI972GDZ+w9yPx9T7uWUzfT7+AcvClOTMORXW
	JjvB0VQmH2b/A8ZQZUjl5LiqMaYsaADQnDB3TqpUA5T1dI7ZREafD/0RI=
X-Received: by 2002:a05:6a20:c915:b0:3eb:4f29:e4b0 with SMTP id adf61e73a8af0-41f33cbb2f7mr3389845637.62.1797003285663;
        Fri, 11 Dec 2026 07:34:45 -0800 (PST)
X-Received: by 2002:a05:6a20:c915:b0:3eb:4f29:e4b0 with SMTP id adf61e73a8af0-41f33cbb2f7mr3389817637.62.1797003285208;
        Fri, 11 Dec 2026 07:34:45 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c72fe9sm1804975a12.13.2026.12.11.07.34.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:34:44 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Subject: Re: [PATCH 0/2] pinctrl: qcom: Add Seca TLMM support
Date: Fri, 11 Dec 2026 21:04:39 +0530
Message-ID: <20261211153439.1306248-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1795517583.git.yadu.mg@oss.qualcomm.com>
References: <cover.1795517583.git.yadu.mg@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX5B+F0UY4+3Al
 z8sYnu3lkROtZxI3FsNEDqO1BN++t1CDi2NAOf7Wbaf3aGu2LKfkBucJyoxcz28YHkEI+Qc2i2A
 eou3k8044tiFMpqbSh+4C4kjItWoQ5Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfXwExEA06pUDWf
 EULg8OwguNYdqlz3NtZG7h37LGx1B29WljhruXZktk5CqOVH4JNPXfCNEAq5nhNkGtMABhgXcM9
 OhktUqxC7URzbp8DrNqlUie27X0IZw4civJE/WGqp9FZSF1p4DIJq+5NNnVZVnAXnpn/Suh/Fba
 v1f96zdWRLaDVZvInLEltsBpwCnnwszrTTW4Y+YV6F2znG9dsrdDtMUJGVM9c1n443OxsOm7kqj
 +Vk27jLF2O0UmeeuBBp5+R66sQNXVS9O/SYUj3o8+Yi3uyprmILpEreUAGy+eIFz6npTx11FYKk
 NBts2KOW9UBaNx85O0la7S7+dKzq+SuiyDXaB331IqUvW6gJR4Km/p5yT+Q66oRaoeqobaIDin7
 BPQ/NMITRdomIGHy48deQWDPD2O2jTBV+WsouVzS7vBtot3pzKtj/GqHl4nsBcXHAuncQcPtx6E
 uL8Q/U5hunzS1+pzCxA==
X-Proofpoint-GUID: ClIGANr_1hgypnsxwIul897Xdiwi7rhL
X-Proofpoint-ORIG-GUID: ClIGANr_1hgypnsxwIul897Xdiwi7rhL
X-Authority-Analysis: v=2.4 cv=MJf1C8Zl c=1 sm=1 tr=0 ts=6b1c1816 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=yc9kpVLTWR7VttKJJ4EA:9 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 suspectscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110061

Superseded by v2, which has been applied:
https://lore.kernel.org/r/cover.1796221003.git.yadu.mg@oss.qualcomm.com

Yadu
