Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986840;
	b=aqAxRBrlmmO1Fmv54yNPi/xlq6jRY79Vypumnp3UhYDKhbzc2hq7ZKTfgd+fIaSOuVKG
	 PDqR2dcta0xtyw62HqyzJYzCE3MKvSEZYE3VhhTvozeC+ynIZ3Wr9aeV/j/k1b/++MJND
	 K69hx08EmnHmd1ZmWtzO9Ms3qgCRrxdreGUlf5vYsGJGJ3V97jnVtq9tOIMczLAtzseeo
	 aOSXX2pKpalTE4LAy7//wYVci+WlAn1EOkFmn1aFD4awErNDvPwbykGMoZu1wRoSsel00
	 ajlS6t8UJnDmUWFTVhrNh31fh2przJXTIl7wFRUcvgn6jDU0YNpmhq5l6HfPGYcJNQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986840;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=usp7v9xv+NMO8oGHENcNAtRSjCknb+hYB69ifF15l2w=;
	b=J3XpVVA1OvF+lOphwVQ6hm0+e8W1qcvRGB9xiW6IrsqozMH1lNqXY4tgyKHr6OrZbrSu
	 KSo/JlPLE3+XhTQPhTen+FHY2H78gygR4Smaf9cObaNtME7FHa9yFnKt7ll7PzNVwWkdc
	 4sCKfFpRjrAxj0Nf+IQAjLl/bPVqhEufYSoU4BZR4OKBOZRgwbo5caG+RuRrYH6XMnT8N
	 6YBkjTLIjVM2w8GQu5wKFtIFGHf2x5jpt/lrbdeLuzuIiY+84FswuJT2ttKiogNawjBli
	 Vv1v4WEW1T/51CJMCsq47C92u4Ku85V8KqSNd6Si7qKCvyL9oOexNPX+iDVJyhI0igQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oU1ygjuY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B1Qjtfup;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E855606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 11:00:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E855606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oU1ygjuY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B1Qjtfup
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pHGX130987
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 11:00:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	usp7v9xv+NMO8oGHENcNAtRSjCknb+hYB69ifF15l2w=; b=oU1ygjuYHCuNO2yp
	ACMrZAAWpSObetYzcWrpRvNtVBt0Ektoo314IIEIRiTx0RVtFodnUkD9ltXhFZlj
	rxfctHie8T7VGL05eXHbIKAfD9zE4nabLLILcW46EaJ7sXiQOtWppy+llOWyTgLN
	ppwIM9tMl01ZdhtUhUbkIaOINOOIMmkaeoGDmpVHyHf9WHS3B2Z8/k3W74cuqdw/
	7Hk0WYwu4GavT19H6JWyQsVAyH6GyMRC248ZKQpSRYomjJ6G2WL2Qx8TDhw3OB9o
	5KWrIUY7o7GLFUr3XF/bU1EE4EtzuhjWLnGDNZTJF394gmHlTBC1jOqUy7IbvRs/
	6STB/g==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8h052-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 11:00:39 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-530cd3dff25so1334241cf.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 03:00:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986838; x=1797591638; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=usp7v9xv+NMO8oGHENcNAtRSjCknb+hYB69ifF15l2w=;
        b=B1QjtfupKYXajZY4FNge7V5BIvIU2zpsxv9eyIDK7dGssgSeRbMSuVeSOFR63DFUP0
         GGqpEFwb2ZTdL0OH45S0lmrOTi1a/SGKJSdN51DndKswLGAoXauqeNMM9YgTtXw9weUm
         7oTcqTpgKp8O9H0iYzFbPOqulLbza4q34QYDqiRJzRxfYnmoYfhGqXqA9sJVfVW6X9OP
         yjzMEjypdrW1aGKCY5qSCCfT9cXyTrFDITTDPFHVx59OwHd0vWObEpq/pCtW3XWmu5gO
         9zouDJg7XXkItiER6v1otly9zLL3VSAJ4oHNm4rdSKAmycNuMveRvmtrs2ol467uO7ev
         lKWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986838; x=1797591638;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=usp7v9xv+NMO8oGHENcNAtRSjCknb+hYB69ifF15l2w=;
        b=HsQxNjX/DTNuSnoYUlQinrNs0qzU8wa7sS3ni+W4jgsMjMgCIga51Es7e9R8B4C/kL
         2GV/Jn2inoYkQazUj+oQTNcy2p7UZtjJShEtiCNP1lUdtLHdzpDIVi48iBC15uWOf9rt
         3FuKPKJG5vK4F49aX5xsCgCayK4uX1HH++BQRDGw41mGezpbUafvWdg0rL6KAu/Z0SJe
         ikHnohE6npWYNYS8WeAuFRz1mJVSNjrn2Jo4HOFEohw2mhKkphyZVKBCjO2EtzZX9ctA
         +cuTMNv/xeK3oIboqSymjvW3ZN/DQ3S2CqmQZABl8buIlBRQwmMma68+Wal0NAGS83lD
         GQdQ==
X-Gm-Message-State: APuU4Z+MX9rTOl1Mlni3kMIRbkFAaDS5Vr62+v2Lq5ieqUxhbnjoa0p5
	y19nT13d7pmScup7Uyr7jXwBxnOIJFLrmGt3mi6s/OlQ+otHVq0lZHQdjr4vhYjLWNhhD8Vk5jU
	LEJg4+LRLU+i6PqxZcMnOWkW7TuxrXiGv9CNhgnkwzMlFHvwiLsRsRkbObA4ILJXy7/SYYCWzPL
	hO
X-Gm-Gg: AZFdTZcQRxrm2QBnQ1565qLCeH7gbprwn81VSJI/UWWgnHyCBus6d9NtDUONazgXaSy
	LHjhGF6VOXCHeGcyIl8L6gwiZYIYGVjBY7neqmbF7D6B4I4SmGE4RmuWJArSSLrD1p4WIQ/Y1hs
	3da5D9xkTKdKN4DYMhxF5j8VYgppmwMgUqpx1NTOe9dqO5yPyY7oS/uB7Q7Stb+DpRt147vZRnJ
	gw4GgtxndFGsRQm6betZJHRPu5E+BUyGV3zgm3V3h/Yop/gqNWnYR37aYrC+9e5f8/d1S1eNNnc
	+s7E4c2LwVP6iI+NMYdrMjzF7Pg20mfUotUV8GoFRRUZaGpgMPVsW6J5+xjUs1R+7aDOaX4glS5
	AbA+gLCM4Qf0dO2bOisSjcfhtIyV0NCyAtF3LiGj33CYW43XspwcNK7jOS5klCRZK73fISnE=
X-Received: by 2002:ac8:5157:0:b0:54d:abe1:b2bb with SMTP id d75a77b69052e-55e9921e7fdmr38497271cf.4.1796986837683;
        Fri, 11 Dec 2026 03:00:37 -0800 (PST)
X-Received: by 2002:ac8:5157:0:b0:54d:abe1:b2bb with SMTP id d75a77b69052e-55e9921e7fdmr38495981cf.4.1796986836435;
        Fri, 11 Dec 2026 03:00:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d095085fsm68332466b.23.2026.12.11.03.00.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:00:35 -0800 (PST)
Message-ID: <834e2091-2e06-4ffa-8b52-7d9b06f00e88@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:00:32 +0100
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
Subject: Re: [PATCH 5/5] arm64: dts: qcom: sm8550-xiaomi-ishtar: Rename the
 VPH_PWR regulator node
To: zhongyuan026@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org
References: <20261209-upstream-ishtar-dts-fixes-v1-0-361388b8e19c@gmail.com>
 <20261209-upstream-ishtar-dts-fixes-v1-5-361388b8e19c@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261209-upstream-ishtar-dts-fixes-v1-5-361388b8e19c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX4l5qC/jDrzRt
 ZRS0MBpy22gi/X+jKESPmjxTscnPgJbW2otG84vqw9EBkQhTepWtTlcClkQf8RhP3jKOH0fnhNt
 2dl46Af+wplhNLNAoGQtWsiHJ68iQ0JObH1qAfCizluXxRBqn1QNleMsF6kYzOssMqQtzWSnGT0
 3eZYBoRRPdemZw4lpu69lsjqonOc3J/snHnbN/1zBlWYtcqQV92aWMb33wxz5YetYlhVCcYv9HZ
 btzS+bWsYbGCap2cFs5blJHeS9KkVQQlPqByorSXwOs5vYOcW0DeAVVEFhVLeCZw4QfrIZC7SGM
 DPA6GIzgGM8YgOEdECvisedP8vB5BS4SY/NLTiABwp145tOsCbShAERzMX1fi/xvv2CFhcTaJeP
 fMM5i4wD685ZAZ9Vt1nWBrBCgmJUf5z9iHS4y2fcWldmPHhfAdCXEDe6GPgjI/EDPPcnHFvcqBE
 UgxbTP9dt+kXBMhRifA==
X-Proofpoint-ORIG-GUID: GuNKaI9uNiaL21cNhh6bJFcFZ2nufWn3
X-Proofpoint-GUID: GuNKaI9uNiaL21cNhh6bJFcFZ2nufWn3
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1bd7d7 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=pGLkceISAAAA:8 a=Nt1mlb-hO7KH4zEZgDYA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX1lbqSNZjvVo4
 SaMtPOAnxfIc6jDVlKLL1dzQK/G/fYJXTvHYhW4iMvhbR5SyMuUuicN7G3yD4vIIx2zOt/xKEqm
 pNCQjUb+D7yxNPJDyDOIHWHhVxHJOWA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110043

On 12/9/26 7:15 PM, Zhongyuan Zhang via B4 Relay wrote:
> From: Zhongyuan Zhang <zhongyuan026@gmail.com>
> 
> Fixed regulator nodes are named regulator-*: rename vph-pwr-regulator
> and move it into place. Also drop a comment that asks for the splash
> memory region to be named "splash_region", which its node name is not
> and does not need to be.

The "also" suggests it's not right to couple these..

Konrad
