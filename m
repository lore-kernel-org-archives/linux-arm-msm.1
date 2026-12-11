Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000684;
	b=5tVHLCwalbhhKh19UfsJv0N2L629R3qkiuqB7CKTX5Dhfs52UYoIkdcUojxK6AuQKP0V
	 Dy+QS9GsMzR11S4khKqYkVjjtqOF0rmFVfY2kD1iiGQFQIglBU6tzcbgRKcRLNojHwSHU
	 6hz7EwBwWSqXyRQaQiKm0JeHzmi0B0FmUxioO3q0LUtSfJdhCnFhPnAGxbT8OPfGXa0VO
	 HtZz1dTqaaTXEU1unChBlOk5mhSTwJFsM4LePhRHjRNzCxq/DiUUsD+bBQBegh8BZtL+T
	 ilaD8bdWwzjzuSmTIarCVLTF8pJ05bZsQstssyIOL50OovHSQAv7g4Dodmo5MCRBmYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000684;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IJ/BHSeA6n/Jq4z+kVCdBJNCGLn/v0tjN/ppYX3tA9Q=;
	b=EaorSNTn+Jtbn+woeShyszPb/LpRewCPpzSRAZqv3bZVrZqx1mTV6LlQ7rqUPkyESaGo
	 5WVVjBwnT19R+kdgSeX8SWG0diW4lJo8BZEXzvLJ9R4OsKgbfO99nQdZPZpAdyJj8n3aN
	 QLs4df+2iRqJBBJjJJYZAoMp1xm0hTUYDSr5WNu/jDtz0T7k16GUGfG3WzSoXtHC9Mydo
	 25vrOep2Vt1ekcvJdzXeTZ3z0EXvVz1B0fo4F6yuF4RTW6urgZr1Eb2AIBHhMk/BZLmzK
	 pqHFPrkUXq34WJ/HUo6IJ1E8i6Gy+Vby7vPS0tbM5GV8K3FaMTyZOhIKeyh06JPoIOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SajLqjDz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E3AejV+4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 302B4606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:51:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 302B4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SajLqjDz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E3AejV+4
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEgBrF074114
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:51:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=IJ/BHSeA6n/
	Jq4z+kVCdBJNCGLn/v0tjN/ppYX3tA9Q=; b=SajLqjDzFjbAmMXk+q+jGI81QLL
	pyJiLJa4YO008QwLE2LUWuyeDy7DmheFKhlMNUeUsWFcn25+b4XVLE2P1NRaIqCI
	9J7FO/CuiHt9Y0bhhFSRPHEWxnfnjrXhgcTkCYuRyeW3jz/Kuyu6h79HqJSoGa+G
	lJLMczAjYAhkNkT+4yP+feea1JFF6impUdBcMtlCg0B5EJVefIRcN2e8IKsChgOF
	CMaizWgjkP8s6m/BTZ0kYKTbNkGKQLsz5NAu86mF6jwS9WuJCLdilbuySYYsAegl
	YtErh9uBn9TN8ysZwijkDzhDASdv7bkyTqxfJmyY/Flet+AJVZH5GAdoZbQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt91rbf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:51:22 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e1b177df04so648254b3a.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:51:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797000682; x=1797605482; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IJ/BHSeA6n/Jq4z+kVCdBJNCGLn/v0tjN/ppYX3tA9Q=;
        b=E3AejV+4yFHh194gkVAZxhHgwx/XGzXoFriM0okaIXB9YBwVT1TJcwnY7Xr9lC/+tV
         WI5tbuSoFlL8ZGsQsKh+VTnbkyFdZfJXzKSbqRQD+YYxKkbdo1dpoNp+jb6GcFqOKHuz
         Ie+aOwxP9/80Jv5nunaIU6paMuAmEoIlCDSpMhc9XI6Q6jb2YQqU1y3stLMswjqNzWsy
         6CvbWBH5bKp2UZSfl6M8WChikO+bCvbwd2kTyV/3peNCKkT3Z4RzQrzOMj+f+Rbm1nTJ
         WJXnAskIgqroPptWeHCr+2syxjCbmYjk6MUtU73Z6VqsZnj+/NBhuiliGle7ioyU7mwM
         6goQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000682; x=1797605482;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IJ/BHSeA6n/Jq4z+kVCdBJNCGLn/v0tjN/ppYX3tA9Q=;
        b=tUxtDuCihsOUdGvZmTKjxMHrNl1Yr7B30bWmozWRxAjyFkkZ1JgF7IJRbAIvN9U5R5
         OO8XJvkD0MEbJxomlvYZPp0gkNtmvVINyCmJEtjLS1BVej+KTt1/VKgnyE1C4TGXbUxH
         ZS/fVHAOz+C7bXiorv4D3O0X79cIGo/+z1b96dFEwHE38YCgW0aDvF9XKWqUL3iO8ILZ
         KwY8oxUbuf0lYfZc7/iLaPg7TBTiwxNmrzrIL7fCEL5EZ9GO1CR/LUF9IKvIJ7ivf82j
         I+gD58bM0WkhPYDB1LhsqwV8W1updvIYenZAFPAuq4TakwHybLbYg47wbGYls35yXmzP
         +zDQ==
X-Gm-Message-State: AB4q+uE6chbcaLp8ScUWWwejr8f8dOk8k+GGACHsfe+RUFLOr7EQqpY4
	2q37yqGxbWmpruTAl/6mqb+WWPOjNRT9W7L2BwLqG2PC8fqJ3NwTaMOF2AXI3s5QgPBhhgfk0Of
	aVeHnoP+jd0P30B077kNHEK3zW0VQQ4NjYW7Kk1FMK11+AZJR7a+D9xGOsBkL6aCLL4vevjZ/Wn
	ts
X-Gm-Gg: AZFdTZdQVxGQ7IaoGnml2R+zzMBHQaMdiCopGdFS9yp1RA/797Kvugs+5VRllRriWwI
	wP0IYW7D6sPoSp7CGWHOkZhrPwvRxZQKosngLCg5Gtcwh+H9e9+h4sartFXKlDPufYlkFFhwz6P
	4gtZWntH5GCJzPWiPRoeagnef/vUSDwwM9IKUL0klLnQrAMGzY0YOrSw70D8zDeuUnNKclYLofs
	/x8EH/auBWwpvZiIVgmupZe0vuU7Cb1Tg0vfXt7+gv77kj/EIg6stnWiPf1incNl6a7rgwWILcv
	RJahVGy/SIPu08n8XEklz9SvOyUxjieL3lOt9OJL4qekqIaSF609AZAcFpSELu5d8x84zZyVj9d
	pVBDkuB6yWSLCg1nkScHjgupE1QqoTYQF58JI2grywqsbtmYDzhBw4VGRS3PfCcnxIpOgq5AGsK
	uom4TEOpECmr7VtFWfKZBaHrxj1IMYcMeSAmXBeUPzbNSYKm9ycyeGBJ7A
X-Received: by 2002:a05:6a00:4b14:b0:8a0:76ea:36e0 with SMTP id d2e1a72fcca58-8e7c80953fdmr2914222b3a.40.1797000681929;
        Fri, 11 Dec 2026 06:51:21 -0800 (PST)
X-Received: by 2002:a05:6a00:4b14:b0:8a0:76ea:36e0 with SMTP id d2e1a72fcca58-8e7c80953fdmr2914203b3a.40.1797000681332;
        Fri, 11 Dec 2026 06:51:21 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f254cdc3sm1983726b3a.41.2026.12.11.06.51.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:51:21 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
        devicetree@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH] dt-bindings: i2c: Add compatible for Seca SoC
Date: Fri, 11 Dec 2026 20:21:15 +0530
Message-ID: <20261211145115.1256764-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <0439e03884c02c9edbec89132b526aaf8f54ae23.1795517696.git.yadu.mg@oss.qualcomm.com>
References: <0439e03884c02c9edbec89132b526aaf8f54ae23.1795517696.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1OSBTYWx0ZWRfX3WAw+0S2uRWb
 y1dYcV/NQYaYJ61iJOrJcdvx05f311RlP2Ut97/TIU/pMJ2XD8cLkQJ5z6vwJItt59qgivNW+n/
 ncaxbnHs7QOswvJzNEkzmlE0oS/XqbA=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1c0dea cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=srThSDHqxuAgB0g8VtwA:9 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: SPA5WlKk2ISOuL2YgBoTYg8tCrfjeyEx
X-Proofpoint-ORIG-GUID: SPA5WlKk2ISOuL2YgBoTYg8tCrfjeyEx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1OSBTYWx0ZWRfX3773Bu6/JLub
 OCyUxgJCwJ6sdkfQ8Itn7u13i4ftKXQgrmNCllRyxMt5y3uxiLc83lKkmNF4tOUwYwbPdNm4iyK
 c1A8wjsfYDJaejxlIrivUPjffxmq6U6rkjFEgcZHeHPsxpGGwFwjvyQaBdgVTtW/FXqxTrIh2xx
 cF/HmHv6MBlUH38mA5qsg23HIx25Eh2/WV/unww8BagYf/xekCFqGCu9MN7VCxbyOjAWuV6qTg0
 4rx3+b5p0ZqZ57UfibSKniQGAM9Cz1mkhdi/a87rcJ8Tk2/+lFEFGg7pj3vPTxb1NRPqeGQwYH1
 QnMgFUa+DYQXf7dt7zPE6EWjkFOAINb/2R+MPqy6f+efuR3u46rdg++pLYjo9JhUIe9CWRTOn6m
 JH5tmi68MYE7vcn5pqqp6bpuDgPmBovCAwPUmnRWUZ5DzXkdzTBS4E5cXHZanDALDUVD7o5QDAv
 o2wDQaPYvD+o/NtiieQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110059

Superseded by v3, please drop this one:
https://lore.kernel.org/r/4d9ff3459f7a72730278bf299177dba558014a9d.1796843191.git.yadu.mg@oss.qualcomm.com

Yadu
