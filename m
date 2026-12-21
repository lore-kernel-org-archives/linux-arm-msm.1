Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845657;
	b=3faLkjQzI7IrY5/ZNZWjfPfiypZ5+GGuFSDVj5C2htOOl/yKbFZEzt9pr2LZRlC2hErr
	 MLrxuoOQSZlTGoR2v8QLHjqMUkKipOajhMtFyMAEoOeLCFOStE4eVYCekVm1MDL0KVqg0
	 yNhbGaESO64NwcROZGdKAW111+nT50d3Epj7C4KJ6YlWzPcTlYIq6H+XQl6zmiYuaFVcT
	 Jnwelf55f+eTuTV2qjHc4Jvo3f/4wu5Fi/ZsF3QZ98qElpHSwv029x3jM669JMCR8fQgz
	 DieIfvLJEF2k6e5XfeOITXaKaDGNwy7OMXgOQeH1zBkMxSXCmy/Ch6a01c5Owj5ZCPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845657;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VrEVdyFLeQQtU5u+JCO64e19AKDIlRysuxb+x7OT/gg=;
	b=Kmr7SP6VllG1YKQJRBNJi0+OYSID4hGk6lIaaNs9WbK00qU9BaOHe9hIIeUNaSTNF7q4
	 5jXtyA88Ily5XgJt6CYs3G6nFKT/WYwqz1E9os2RTlkBhR3q0lldun7+mTQXQ0o7w69yj
	 Cg9pDNqg/QDYQmCnmjLJEDfXH1yTQ/ij3dOrByc6LqkhutoMInrexZ4mwMptZgi2Refhp
	 VqYtMsUpG8pA3ccpyAH4HJzPWpZc/QGWgBviwEtmoBpidhlJgKXzBu8EJ9srHBWPXAMRL
	 fFopJU5sr9WqcpMYN0jmCbAA2Ldrrnb2vA9bYGzQ/ubIukwLT4oAPtse0o4lh7t8ofw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RPub21AJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SsBv75mB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07CB1606A334
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07CB1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RPub21AJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SsBv75mB
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pgic530465
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:34:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VrEVdyFLeQQtU5u+JCO64e19AKDIlRysuxb+x7OT/gg=; b=RPub21AJhs3XImRZ
	p41GwgI1y32H1OvAzuQ35ZfZoJxaa1u/tBblaXHSAk7ixku1TuC88AmGMs8FTFuZ
	nJa/xgSM6q7o48WaJjA5+l5kgHU3+KIhtY66Wg2h5GVu3eegyuRxB62TqMcJ45R3
	SLHZMfszWM2MN/q5SkcTOnlGtrLJ84PrE3pyJtmZuDfsjStRTmQ7urJtBW7qOGyQ
	S8+YMPTJlL9B8W6+9+1rkhNUSyfUp+L2vdoL6EiML4PU/2XpbrNEZelmDpH4Ngbh
	3loSTSuLY9dZqj0WcXabzK/OXLd6eKxr2ekR6KHy10xwobkQkJhea7T2e9wQgVAc
	de8a/A==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3rgk81-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 09:34:16 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-560753501cdso2450581cf.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 01:34:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797845655; x=1798450455; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VrEVdyFLeQQtU5u+JCO64e19AKDIlRysuxb+x7OT/gg=;
        b=SsBv75mBXJUXF61rvbjn8aCM3phwVKA/XAah/L3bhFKPBNGXFmMdAdc6yiegZeEGf8
         WFuQiEA7Heh3lVKD9G8Pat1B/PSr1I5OCTm9O+ufMS3KYT1OH3OzOew0VVevaMlDS5YT
         W7MgQDEQRLIUPgWU4WFLa+TuMhIJUPdvV9SB108yZRe7rruJhO3Mirxtsc7yluA5dQDL
         52pfTe7TIe1dwwPly3JSBQ6sWVuvjfIhiWaTvSVnMdwUVRs+8OCcZRzr0IPkuVjqYcK6
         sMi6bjDkm4bjMopiDMXVXAMZ0Tqjc+kxmPVn1sJLDruc/3Obco9ZJKsZXEard+ltGpkI
         Ecpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845655; x=1798450455;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VrEVdyFLeQQtU5u+JCO64e19AKDIlRysuxb+x7OT/gg=;
        b=j0Qf96w0C3G2d/q56XPFOrXkPR45xmsbIuyWBmsZvwShf0ZjWJgBYBqNx6ewK/XZCy
         VRJAG3JvF77Awib9bhTyqWhNiXemU+xYvYFqo/WMtsESlCYMLAXuMF0iEL0mywMKYSIh
         U57N1IB0m3vXiyjIK0Bfbo7VB+y3ixflREOoZud9buP5XQw3ynwZIStH+de2HTyvFuda
         Pzzk8nC2Vr5cvq92bKOqqOi44la+jzl9nI23rZjq5zNr28FSBE3k8w+HM8nADOCnOZ+n
         eFyT9y6MEoKyHU5HTfdMbGOzpZ+O6sqWanfH2wwoo5qFveXA2PYnqwxdGQshmt8IeTJy
         +QJw==
X-Forwarded-Encrypted: i=1; AL+hErHwrlZUsriYb/9Hi4CaL08BVJqaNnyMfarPhvYlSgXcB/q6xFWDD/bwfYhSrZV8TffD7HHjV02C+L3F9xLA@vger.kernel.org
X-Gm-Message-State: AB4q+uGV0X04C8pO5X9sADgzpmOfbnr25yQyJubePrO57rhhhxYw5Dlr
	QSdi1A8D+4D/X9ZkOAZF3GUQxH8PRpce+TTiV20mYP7kVYbL3b7nZC9sfp3/GByhuUVOhs7fNLX
	o6YzZy/OjIr6SYTGqTF2tbTmECA9ozCS6PxsnYNXDX6tSMrtsEyWYqCaCOvOvovY+7J7b
X-Gm-Gg: AZFdTZd8vBs3OhRhJUwSO+2+hJfAXaZCs8+1RMFZoRSODqOH+GqGDgkZlmOlxwkXPvO
	Tr55yc633AkWEKj1RLQiq+qyplIWfkuADKpxGToKh1+zfvG1v4BJoLM2h/PrHhJdql5vyHxA0Pb
	eY1oa5Nn3MBhxXxdDdLqmktkh90BhjcdcC8TEm5EdCjFYpLaUhnLa1GIIyL6a+ECr0wwV3t+fnS
	jt3tdsjWuCPExPOo5oQj+MXdhXMsFsHAKChVKI/K+WLy2gYM2FJFt5uMKEM+N2OsIKyJLMdfgAq
	bAzaPBS9GpG5Jj+RpIbNWpPZQRJNWJIkCyB/rzW1EuYoJ9g1Jxs8zyOGRC2LOLyvdJWEH2nfO4/
	45+uA2gV+3aDKp52zgjpiaHufnnRL7uwUeGXcNnydGWCGRKqOxCu0VhX2I+rghRPNI+Q+7+JL6S
	ulmiCOeA==
X-Received: by 2002:a05:622a:4259:b0:560:7c8b:23a5 with SMTP id d75a77b69052e-5607c8b252fmr52846661cf.5.1797845655029;
        Mon, 21 Dec 2026 01:34:15 -0800 (PST)
X-Received: by 2002:a05:622a:4259:b0:560:7c8b:23a5 with SMTP id d75a77b69052e-5607c8b252fmr52846361cf.5.1797845654557;
        Mon, 21 Dec 2026 01:34:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de39sm163076766b.73.2026.12.21.01.34.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 01:34:13 -0800 (PST)
Message-ID: <003c4781-71c2-42c8-83ad-bc44b864d369@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 10:34:12 +0100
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
Subject: Re: [PATCH v2] ARM: dts: qcom: msm8974-hammerhead: Link the fuel
 gauge to its charger
To: emcp@enser.io, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261221-b4-hammerhead-gauge-supply-v2-1-6dd427d1acd4@enser.io>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261221-b4-hammerhead-gauge-supply-v2-1-6dd427d1acd4@enser.io>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX4MI2xkWeEBXC
 lS3twV04Hom8RW05rMPZlRuqOoQNRnOkNbO/geoSVBfwakqUjRxGtFObWIxCWQ7u6G+uktJ9TN6
 O62n8yZimn7JFqeaVCdXlu6TaiOM6NrHq0ur3n2ftyOopJF/IBXY4JgvlCKxsWWbuE1wwfpQr8/
 f4Z+Ov10JbHi7oAs/96x0/xJ79+QotWcn5aPmQpfLNlFUR76nh5C12MnVqD1ZHKoYnho9eAnuAw
 p7wkkZjuOKrlkc6ZOguNpaoBDV1eWWR/jpwMiuFcUVENbUN9Lo/2YFTCPRE4kOTWXvTP1Wdy+mu
 yV+0a2SVJ+EVsqOPtOrI4F+n2dU2RRHoJlgYOMDz0yzaHs8apEB+cykSNM0AJm/bCBTqFDBT/s6
 AGR5qVwl+xGW9dD9zz7iGLk/XJ7zvXzQSXCLlfXFhJm324Dnsp/FD/feH3c5RdWXJswJfyKRQgG
 7R3uJe5q3NPobHgduEg==
X-Proofpoint-GUID: m6Wd1U-cSN_PjUmwoLN3BvMUZ5qxw7rA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNiBTYWx0ZWRfX1LF8vMU/7Ed/
 tkz2NeNfm/eVyCBy5B3JO3N7BKJ2ysFw6c3qxD4ba/h3b8o98VfQKgZvMC/KcDcEuCxsdJFxp3Y
 utfCqRZCjbuqxjiBO/CnuZfZ6xpWZhM=
X-Authority-Analysis: v=2.4 cv=GYSCDgXL c=1 sm=1 tr=0 ts=6b28f298 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=KWQafdZA6I-zbl-kF60A:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: m6Wd1U-cSN_PjUmwoLN3BvMUZ5qxw7rA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0 phishscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210026

On 12/21/26 8:48 AM, Erik Peterson via B4 Relay wrote:
> From: Erik Peterson <emcp@enser.io>
> 
> The max17048 driver takes the battery status from the power supply
> that feeds the gauge, but the gauge node does not name one, so the
> status reads Unknown whatever the charger is doing. Point it at the
> bq24192 charger with power-supplies.
> 
> The driver passes its fwnode to the power supply core, and so finds the
> supplier, only since commit d7dc0a8b2467 ("power: supply: max17040:
> pass the device fwnode to the power supply core"). Before that commit
> the property has no effect.
> 
> Tested on a Nexus 5 running a 6.16-based kernel with that commit
> applied: with a charger attached the battery status reads Charging, as
> the charger's does.
> 
> The code and this changelog were prepared with the help of an AI coding
> assistant. The submitter has reviewed both and takes responsibility for
> them.

Same as the other patch

Konrad
