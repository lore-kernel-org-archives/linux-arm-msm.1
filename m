Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033818;
	b=TYZTWYIMFGe1+kTq7Zhoqp4xetVgYw2xLFk7B1iTwxDiDysmtaqRI5L9bpilkIeD4FUX
	 huToOqnyYcKZdIVwl0h+j1KpEs+VVvHpmHr9AWYHSborqL4O9sMcml2MSDw+EAwdSDb/P
	 5nIeVqzbWR8TCI9okFGUQBMok6uKX5XyO+naYP0UlmsayXmKftYVasRjwhsWd/uU6KzGb
	 6RNSn4xFcIQUwUb7slUFtpVWSbGscxEOyN1XKeDIFiz6uY0KfyUj9cKVdY7DnDyHXwbdE
	 B9dUZPmsEAnO+6nWGK7f/MjNal4co93w8QimjAKyb+mnxZ2I/3Y2Q7nsKI//RKlfYGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033818;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=28AlvJ+JLrGqMnmUXQ5Z0ZtiNehSe8S3wGMs7nfdQr8=;
	b=b/k7SWwcONmqIoJ5NZ9TidD68HH9pXUdUBeQbYrr/0Aqbk9qjk9EtbPG9uH9tDddgKaK
	 BR7LEVC3rrghnucmv/dCYnlAR+r3oJePnznqa20Qq8FRrpXP+Bj8blkxeo1mCViiOzlH8
	 AbbHJfpETLajBdGHhlVx73tUeNFvOHDJFCR66XLNQzlH75B83yTW0f5te5JH3VVMtGQ+Y
	 OZI7LHUdH+6pCPuNC0+KmvR7mA6MNSToPbhg5F4kl2eSvBihSh0I05H5Ejybjl/Rsl/Lt
	 scnh8C10l5cQU7LtM6YbdzVRKeOP6o2unqYWRxi5l3K/augBDym32Z99WWu/yGcVkhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BC+8kRI+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TkU2qPuQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ACDD606A339
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 10:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ACDD606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BC+8kRI+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TkU2qPuQ
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Ux472283525
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 10:16:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	28AlvJ+JLrGqMnmUXQ5Z0ZtiNehSe8S3wGMs7nfdQr8=; b=BC+8kRI+UrT4J3hu
	8SeJvCchRjWVwBqJ4oqgZcxQlaL12uXkmjBcdpWkZxSDLQglm39Q0xlGCpEeP/KP
	vkcCqHvHS6Skm8Ps2BWxkF8rGJq/pt0y2ibDcnNOAvwEDrpNBJubhraifsDbVKSI
	MRZdiG3FYKqurnf6VN0yTDEFylcRvxIFV4Q/K7F7SWhbZLj/VdF+FEd5PuOj3IDL
	r9FzF2N38R96VEiBZ4o1nE1XTpusdWvyFiB3ZxdeZhl41ddBazB3xc4DUgWuBx0B
	L2DDihOWfhJlgxCL8hVD1crQiEHrvvIIqTTcdISKf1/MBi2MUpHBgU6zwIfaKHgt
	S1N0hQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndrfeb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 10:16:57 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-947a607ec40so1038414785a.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 02:16:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796033817; x=1796638617; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=28AlvJ+JLrGqMnmUXQ5Z0ZtiNehSe8S3wGMs7nfdQr8=;
        b=TkU2qPuQ5Xw7JNhT+RM/NfhEmOJEbbew2vp/uJjac6t02dC7l94IBURwugNRBRcyn4
         PJ4hfjxOaBUIanbWlcHYrJJ7TstDB8ahZIOs6kx5JNyu49wHy2jKHVZ77ROxBoFE6XgZ
         amWqlCA4+UdSO8/KywwKQK+SGB4kwoxFQvnP680lvE/e7/6v9uz6N12L8SBm7bOgx1Am
         Q2auOjgmf2f50RDVuZWLsmN1znmGEjZkNsG2jfot+wDW0Bzutvp1L4uIO4wVHPgwaKSo
         ZmeJb7LpXa+49JEQ45wgTsGmNt9XWyJ57eDV0y6Ep3E4vPhvqhy0CZXJH9n1h3UTZIDG
         HKZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033817; x=1796638617;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=28AlvJ+JLrGqMnmUXQ5Z0ZtiNehSe8S3wGMs7nfdQr8=;
        b=uwQKZVNGt3jYIe5pDip8pKPgm0tZQM1DceXcNit9K3MSKxvFxTaBHFOcTVqakyDdlB
         qB8/PFxe70cKN/OKqy4tYQ4ww69H5VHfWs7pcEHDig20y4EOGz9Lamu+UxB7d8BHyP69
         Zc+z0uTmPHuNVJPrOcMBxV5k3VxB6V2NPtwooOuLdpLUEn1X73w1w0FQR7R9SeDcoMKi
         sGKCiNJV3nMVGARFppWJelA6hXTo7kGC6AYM/ByxjLmVAdufUqd/O6AeNOfY8Kh7mHZQ
         t4j4m94xkdm/ZZRyOAKAnxG82763fr+1gzdEW9g+GimsbBktRBDG4uSSFyKdePjDPLJO
         jh+g==
X-Forwarded-Encrypted: i=1; AL+hErERBOFbQlPOLKoHZApkoynzKHiS2V+7HoKYT5MTXWtpmo+JtRsZA+6qH4IJTzi/sWVMH7lff8XeZCnuOjeE@vger.kernel.org
X-Gm-Message-State: APuU4Z9awBH9doWCOVylpjky26xBGChrmEdzaYEMfEBixBKEMA/uAxjo
	VSq41rpDdz8KR5oJvEKsJUPvii7IQSlCTEVfq2wpn2+6jx1julk53nS8rBgem7otLKm8dZKruHE
	FtRF/kYWB5PTw78ufIuo2mjquC+JFnaeq91wxIy/2zL+lcX6BemRXBNQ48fYnL9hA+ZIG
X-Gm-Gg: AZFdTZeQdDhmsAkFjidOzSG6u3bzB++4Pu0uxFr9rDrS4X0EBGvbPHftyr7FQU+bWOZ
	X4fVW+dIXQK+fyW5ZgB/PzWwfXBdt/xVZim6WwqcWolFJpKuAjYfT9aU6OrfIxSVrvv+94J8BBr
	LKZbwxYy7ECrbGR9aCRD77j9iyGnhKxAqKXmt4RW40HyNbi3V45Y3xNQu7UaQkbcN8N8yOUOO0Q
	DZ9fv4VIGpn7XkBeoLMY/pudbC5qubZk8zIUVdmZm2NOgdPixinicpwlY5Ydy+DrdBXajMwQ9En
	GTdBRiPTlQL2Idi207tGCA0QdWXs92LGqiRcqqAKR7sE94EgoeRgzsrbUvhvq3XRHXtdg83mWD5
	6S/xXaRnon21R9EMKeKF14NsHL0t8RI/T+zjS7RIZKurCHFkJESeg0oSn0aS8dmYuAk/SxuihMU
	L+qqq7TyJgAoPMt4dFtEKGOpjtrf33FJSA+yiHNlgQbVXBZmgYogzKr1AHk93C9A==
X-Received: by 2002:a05:620a:480b:b0:949:3017:1f91 with SMTP id af79cd13be357-949bab23b74mr5799394085a.48.1796033816615;
        Mon, 30 Nov 2026 02:16:56 -0800 (PST)
X-Received: by 2002:a05:620a:480b:b0:949:3017:1f91 with SMTP id af79cd13be357-949bab23b74mr5799390685a.48.1796033816077;
        Mon, 30 Nov 2026 02:16:56 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884865a2sm960347215e9.3.2026.11.30.02.16.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:16:55 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        phone-devel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v5 0/2] pinctrl: qcom: Add the Molokai TLMM
Date: Mon, 30 Nov 2026 11:16:53 +0100
Message-ID: <179603381041.18475.9152826261752552037.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126-molokai-tlmm-v5-0-ada44435bdd3@yahoo.com>
References: <20261126-molokai-tlmm-v5-0-ada44435bdd3@yahoo.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0d4d19 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=EqrbEwyczv4Pcu1UhXAA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: _f75PxCeTiEUoZXEWCS7B6GQ-613SZqc
X-Proofpoint-ORIG-GUID: _f75PxCeTiEUoZXEWCS7B6GQ-613SZqc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MCBTYWx0ZWRfX/iCfVKQSDRHs
 emiKUowTvoi68+gNUa+kml3vnjMZq6CxkBiWfEJzz60GMQVejDBFL8qtEyhT1dLldVLyg59aEaE
 cCuxMcdiQhMtCm0Y0NAIvCl/8n96MGA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MCBTYWx0ZWRfX7ohTmH+/AJR1
 HWb431cb/ZUdhIuLeYe/4r7aDs0zpRwBvQP9F18HCFlqw5CuQRCQ8UCAw7XhZOJ82QU5eQ6Uo7P
 G48+qMC1nj2cih+IrHR2SuKpBYzcTzDzPOZ4oU44Xz7ckFOM7Zd1owLlqrnlzvz9WLuEwbW6z2+
 DLiGdattz3jgE6W+ANhbWnF7wrKmDq/j30F4IuXGQNDzBpHNBw9+pveb3L1CQpKkq6PoXfZnrUQ
 ZWYKROCwYq2gs6a2bc4okvFIXYOIpXf07nkZXFyulI9BKfK4xFTd8DU5EhQvvXdssv75H4P92h4
 vTtN5n4DUvIAKx1EKC2FeSLDmjGBUB8NnRBs0uWP8IYa4L5MGlik1q9hHobiwBmEYfqxr0ECkrx
 azzAlQqK5PB2S/YQQvj+bOq/jcCcbVHq5HmcgDLN9o/+bpvHvjVAlupN/idHh0wibxmoQne0s0G
 8COaKgX5kluzeTNcv+A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300040


On Thu, 26 Nov 2026 22:21:56 +0530, Venkat Yadlapati wrote:
> Molokai (SM8845) is a Qualcomm SoC derived from Kaanapali (SM8850), found
> for example in the Motorola Signature. Its TLMM has the Kaanapali register
> layout, but 205 GPIOs instead of 217, the Kaanapali pin functions on only
> 29 pins and a GPIO to PDC wakeup map with no entry in common. With the
> Kaanapali tables a wake-capable GPIO interrupt is routed to the wrong PDC
> input and never fires, so this adds a binding and a driver of its own.
> 
> [...]

Applied, thanks!

[1/2] dt-bindings: pinctrl: qcom: Add Molokai TLMM
      https://git.kernel.org/brgl/c/80320cc78e49d7d718960d0ae150fb7104c92612
[2/2] pinctrl: qcom: Add Molokai TLMM driver
      https://git.kernel.org/brgl/c/9a8c5283696715329c3397cfc7902b109fa2cc26

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
