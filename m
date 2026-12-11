Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999451;
	b=Ydp72iNfZ6Azbl+9z/ROwpECB4eTWaJ+ceWzqRzX8pds8aMG7gZ+DEKstchUZopQqO/l
	 Vsvk/DtOagJwloIdjS+F3UJaHxvN6s0P2xBI4yjfH66Eg+rdFOkdjEnl7UU/vIlQSiqKj
	 hpXvixWERk8Iy9CN5jwAgtoilYTmJAXeE3fth7jM5Ea6hEW0GFmXY68ROLL81Uo4seBMF
	 0SgsRq+8IGPQ9WjrBKq/O2dqilWFD/toZMjwcaSeIvR8T/Ts4PiwqZMduW3DKjUeiyXq/
	 z0ciJuyHuj4GzQCXPBqRMpeazsoGYhXSeI0Xv8XMb74+It0thbgjwFFouV+hq7UUaKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999451;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=i/KjR3XlimMHa+GMxY7miVAaf0hguwki2xaR+FxLO6Y=;
	b=FcdimQNbalrE0lUHN7WwNkm0zMeIfa2/DV9fMQdTg/EOm+KjnPVMs30Y1ShTZZjSk3wc
	 RqGKVx2fATAyJ09D9e2D/vAovisXGXSrcgm321w/fiC5OrLH9q1KWHOZB8SR6lzERbSbf
	 ThO86cZRf38gvChjoqghqYodEnJ7+CLYwphzTIFNyPRxqdXQMEEmSFpE/V9GL1XcdsfOG
	 zCZ83tTCXdLiMrw6kt5uVz2eYMAOLXc+nHBxxhjDS9PuwW01yIZ7aDBJ08Y/3JnOwzx97
	 e/iw5/cWPf1A/X06SRYn2ep5rZ5+Ip0Hc1ZT6flAuWXztvg0QC98GiRxmVUzwGCDC0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SOVqjpxy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PD09iWL4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2492606A325
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:30:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2492606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SOVqjpxy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PD09iWL4
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pVjo3513034
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:30:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=i/KjR3XlimM
	Ha+GMxY7miVAaf0hguwki2xaR+FxLO6Y=; b=SOVqjpxyc01Le+vSO0iFGCDTqaS
	005RlOJT8O+zFHwZ0qZWjP4rq3as4xpAJ/SrquJMmITTP6I3iVgwR+IhKHxOfciD
	x0b8DhyRRCIoZFGfuucwrGnFbSdgYxaF1zIes4Vk7QfbpuiyDMa4SUQfGNChi8xF
	eDIgYvZGgvBtlVNKAFFxDTD5L1uvHnWGi5sNTekWkVIGCI3Y4fPXMD844Q36fc74
	Ut5YxVN7Z64hO7KC8+2e4hjiRnCpRYv7GpFhXKy1IWNV7PiZpMMbWwize1+0LkXw
	cBemDiY8gUf7DSscHq7lYprN0IV20n7nCN/mX8qQQQoz16pGgoxCYcyrxsw==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdbmr8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:30:49 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cc4ac5feaa4so604306a12.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:30:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796999449; x=1797604249; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i/KjR3XlimMHa+GMxY7miVAaf0hguwki2xaR+FxLO6Y=;
        b=PD09iWL4h2rlqGa5m3IfSMuy8nai9fAFO+zNONwGtuWrdrq5ehgF00vcqqjewbUZoF
         UK8uV7V3FQM3U5P0sy/NILePDphpeyQYHF6BFQhmhx2VJa9AhxX1cUwZdvnC7FgR16Vr
         ZA+IUT3fGhz/1m3AHbFDc6AYHGrQM/mMj+2fASJhqFm28AaU1LAfUAHHdC4yKoRo9N53
         z3YeRZdm/O9WG4vbECHBcpkC+1fL3WxSJYHR+jNNDcwNS1BBVWDNDHJQ8gqNWWCyMmSa
         8ZJKZ+sb2ZClaPFG7ojDvpKnI2J9Fp9wON90uFhE6Qxsw3LwgeOevz8iN1LcFHwnqBRJ
         rh2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999449; x=1797604249;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i/KjR3XlimMHa+GMxY7miVAaf0hguwki2xaR+FxLO6Y=;
        b=aRxkJ+x9+JGAITCNbaAFmfeM9sYesHjWRhdUbE0LNpVQvc8GVZHdtovXcT9Hv2vJSd
         wxqzXifccZfeo7RgTNP1ULzlHkvbjA0HI55Yk7U5Ml8vx9+TyGHa+MgaWj/GLs7Q9P/j
         Bgddq2xWojzc4MHUKmFhJOsOJ7i3i3wyBDPMcuNY3QToWwnmQKwktbDarMCyHEHXYds9
         aRFszt/P/N4AVAt8mLH/zTWWh6xhy1QxYVbLJZsTm/QuPonyDej2r94LtCaHzXR6GO7G
         XAjdcw5OjBrmRTASHQkF4bx2XT2d9W70YIpi6VRaeq62FX7xE8XMRGkDTweIykGc9Dpl
         9yXw==
X-Gm-Message-State: APuU4Z/rKSeZoQjqU5FRbJkXfxLUbDRD01k9WU8XfQUvvPksXbtMFwPD
	WJHkj7q7pFDqbIoDHemx8fieeGgTQXaSReNjLX2SCClG1om9oQqBy7X3QL2c1HSmA7WP5K4XyEw
	mcmQgg3RhVhAg4JXeVCt3hgSNgsZGoiLGo7x6O7MIyPPeqtZ+JsNPgh8lwEjv82E8JiXo
X-Gm-Gg: AZFdTZdXuGzlC3TXQg1a3yXTXi2MkA/fuKHh4dR5D2lj1br05MhXrJW0GuFvcvw1vXY
	8TLAzWJ/JNtAU1tnrW9vvSnhXea0PE0+uLttyrVP4+l1gnzIABjknWiQngJiqfGH/lWbUj91jMz
	Zo0kOLgrH2bu6pwQZt3SkGUWZMFMcUNvB4Yq6WC6RozvBduClPn1vcxjcqhxAN+GFkGkDTPwKDj
	rOBE8oHlMrUYvwzZS4NY5C9R7UXg2FxO/GkQl0YVRe8L3akSOUkFgVBcsGEb4lCrQJzXYM5A/ZY
	iuknBFup0SzUvTyBWdsjgeIBz3LT+cx1fxSGvhl3ADfyWRmf+qKLW/i8XWAs5vVIY7R5S/GpdZT
	D7B7j/0wYHb733C1/8rrunFYnhQvVQrZZk/C1okWGD0/FYVHtrpDCbls5hqUUKCEbvDwV8+ftS3
	9BiaSI5NKLyBtXn2JKeIcsSK4DywbphLbUsgrrNJOP2nW70MjuY2KHaVH0
X-Received: by 2002:a05:6a20:6a04:b0:3fa:df2d:d3cf with SMTP id adf61e73a8af0-41f32788e02mr3093366637.14.1796999449011;
        Fri, 11 Dec 2026 06:30:49 -0800 (PST)
X-Received: by 2002:a05:6a20:6a04:b0:3fa:df2d:d3cf with SMTP id adf61e73a8af0-41f32788e02mr3093333637.14.1796999448534;
        Fri, 11 Dec 2026 06:30:48 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1999f5c65sm1371204a12.2.2026.12.11.06.30.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:30:48 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH] dt-bindings: mailbox: Add Seca IPCC compatible
Date: Fri, 11 Dec 2026 20:00:43 +0530
Message-ID: <20261211143043.1243144-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <1a2010d7c4f4ae5d4629d2709157d7d47c20b3ea.1795517600.git.yadu.mg@oss.qualcomm.com>
References: <1a2010d7c4f4ae5d4629d2709157d7d47c20b3ea.1795517600.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-GUID: kfGoCaBJsVMn1hMQEVdMfAtcVYVe1NPn
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1c0919 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=nMnFlzKntiaO6Jat-1kA:9 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-ORIG-GUID: kfGoCaBJsVMn1hMQEVdMfAtcVYVe1NPn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfXzc0rle7yMaxE
 dem9bO8b6hy0iaKe+KIcSlodYWKTj8zjBNvHXN2bLJazAYAO01d4u7UKzGSwkuOA0SqZiXb30kd
 +uGKdFwAUTHYEqWMm+fD9ojzB4j9fipaoDD1IeF6MQf6LePeADs/aaD4mmPl5UWVupGzb0bXxvi
 wDidwKSwkWgPUrmHrtKEsx/l3b+vriBMELOMQLZyEmVZJQZUMejPjlwP0hgX2JbpF1Ydz4o5Ke+
 +F97FZsCkw1unkt6Nws+9PyGjC1X6aqfrE9cNCaP/IDn5QfLYD9nU85ARHCLPiEDX9W8hHYXd0m
 FJizy/0V/SoHnK8PcNbhR6M/8cDdHz6TeAr6YaxqWU9mRat1D5iTCDFTd4xrPh64/0Zuk+UUJWn
 G9l9Yc3wYoZVdcdcPDQrqsKgqSxpQzErVNvn2vbfHGuKC7Gj7v2BwcL0ZL2zmYU3RHnZxYGdLHI
 ClCBOmynPbirIGl9jDQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfXyq2bszo7o9V0
 wWqaKZRc57QLtm9H8kmhkhFyT8Bk/zsrzi4jcNBvoicMmn0xJzH7XH9g/0ttXxsj9UEqDkpwbe8
 Ipdd6hrBxO3RIhSTrwpCTcop+g3hTy8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110057

Superseded by v2, please drop this one:
https://lore.kernel.org/r/cover.1796215830.git.yadu.mg@oss.qualcomm.com

Yadu
