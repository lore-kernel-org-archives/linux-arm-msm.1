Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997215;
	b=4CvnIujxPGUkn3/10UAqR+S3ERa0TpCfU/wdS1AnIpt0N4pyv3ATSEIQvqAgdBCNAX5R
	 BLWzV12R3aL6i1oRerjv0kpLBZ5msAkC8S5rvYTo8a5PDUAQIDW/h3ZAf6Fg2WOKL0vQz
	 4E92hjZGibBOoxKqLKWJ4Nt8oY5jBeEss8F+rrNqCBAuCQPKECXXukSOLEMMhH2cvUXZM
	 JnPKBFD4vreqYGlP0sUA4yGDZ4e1tDpnP06b+v43OzXfr+XqsoKcsEEXr/hykrUClg/pU
	 ilvPJjdSW8i3SNpkdlIuvcePM0GFzq37YbMPKLNUm31kdUNDnbmOk/6+p+LTE962fMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997215;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fGxz7oGFU+a9HIPhUezHoNh4QI+tKa7I4aUphdtWIIo=;
	b=e6L9Aa1RwHAHbZqxzwbpJQ9PapjN1BJmCxKCmKZtlwUh5I7OvmXsSammgJRTWavUh/Q0
	 99OGZuBexlSpFPFq4vtxggDYn8AwFOVTGVHzEu/iBPGunQHgNN5UmkiCCksXe+5kvEyK3
	 wuj6JQGL61A0+Ok8WqznFoXIdJKSLWH24znipdqr5O39PGHHlFqkVBTUNBjWmtTsaYXry
	 Wjr2ZsZOJkOJYvftVn0/po2A5j6pa0oR7rcThMWpB6hkkEswiOel2TrCeM8oT6ctt6696
	 gnwEjebBJqPqWMMyEzxsZLySv3WB0B/Eto9klx/hID4N0QCpRYCkw/MBzV0ztm16riQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a69N+IzX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="g/0eOfXO";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AFB8606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:53:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AFB8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a69N+IzX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g/0eOfXO
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p82v130782
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:53:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=fGxz7oGFU+a
	9HIPhUezHoNh4QI+tKa7I4aUphdtWIIo=; b=a69N+IzXtSJ/CBiMH1a2UKhIDFR
	oO/2TMUw0nxaC7gt5t+Me5RayB34GV5RFy55FKwIDo+TS42OR09mcOZuPIX7YPue
	RQkbBjhnpP9C1zhlsi3jV8mdhMLBNc4fmkiRw2U2H5OMY0SKmUZjN+aLDItOFp+y
	8oHntqwnmhcXsIQGrrGu8S5uC7+onyCcvOuNMfQOK/Hqp+gAj9PB6qILMa87Zoxf
	8OWPsB2PKsLLUclW1uGZhI9i7SDkAo0EPZ9LaLjfnkH41e0XEtodgCeJOY//mPD7
	s0u5Xon/Bpu7SyRzAMrsO5Whx2OGVS8a3d3uO+j7njdKZCBech5svucrIaQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8hgkd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:53:34 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2edd25534afso11749305ad.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 05:53:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796997213; x=1797602013; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fGxz7oGFU+a9HIPhUezHoNh4QI+tKa7I4aUphdtWIIo=;
        b=g/0eOfXOxepa5quvM3z/y8Vd41CXVyd+eZg14qBzNs+PQ8d5PF+7ZMVf+n+gj12E45
         Lq7+Kb5vzm5p98spNoWKIEH6WJftfnNtMGxkVzBrjFrvU1lTDhaDUqKBN0y4zeE+kgaa
         Wn2C0MzYdbhYvA7FgC3m98MaXtlwXTpj/G9uAbt/p7jNzFSIwXk7IfbBRAX2tRbzZtQS
         7EvfSIeQwGb1kU2dR0tW06dJnleUM7Dd0lP+Z8RvV6RCBCINep/nhrViglVP1CJSg/HE
         XXdVWlpCvKTj7Gmr0BrzgOjSZhfwijE54jIWrMNSG20Em4TLoTUrzOW07Hl6jxT57UcH
         wCag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997213; x=1797602013;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fGxz7oGFU+a9HIPhUezHoNh4QI+tKa7I4aUphdtWIIo=;
        b=XxQTOCgoWdBQm/HlYyrCpOL454dmeKz2a102l9cv6XJ7KihiJmYsHEai4utBlsd7cE
         nv0JSZ6RrykVC7bIgGk1N6u4V6Y9IL4hcoYMEaCU/chE5MEA9zJGuoTmX1ikRpQA0xjR
         cyepEqnTIwvD5AM3GbOn5AB2ZtDcd4/1XW0sMymIGnyeFgR48BIDM72VySCaZqJ2LRc6
         Dzew3UC1oWRZt/xsZxMYQuR9Yl1r0T7Yf+vqqToCASs9AZTYij0i/cC7uDIVe+zzB5Z4
         pOFNlPFVKB/f9mb9wcLGinrJ89jebrPhqOKlgSMY/BN8lq2d2vsgFnOt+1D3ILVvqduW
         5NJg==
X-Forwarded-Encrypted: i=1; AL+hErH0T0nyUmUex35bpxgte9bYH23B4yF9qOiQT9//d+Lj1rC1EJlRQeYK+N7Nw39gKEUOzVLNXwqAMBi/NUaN@vger.kernel.org
X-Gm-Message-State: AB4q+uGB/JCHK5g0usVHjZudrARZeZutw8PFmwh6n51Smo/joy2YQWu6
	auknwecsRzM5CHz52oOHUVDHZSmja4RZhjnkH2ZHLPwqDP7uPiFnl+zMNsfgZH5Ua0iwLHMi8Zt
	jfIyIeWZHKouNoGDhD/TY/25wRDvDxg+Q9ico2roWtETDg7Dk2nMYPX7eoc2qeeHNFJ8/
X-Gm-Gg: AZFdTZfPbgFfRGaPZAmfj556FVmlLSAslIRQZAJfKPZVCPaMupX4Ho8Oreq88mBjcRa
	UM6GbfPuPf6wmiSRlh22aFiskiHgx5EoV36MPxPoG/azBhbt8D2GSFeqTbeJdHffk7KKTDosTJ/
	PUHcNIg9UjdVgrELbx7qXxWDyksiVZtQjIFioAKE0poSjgIIUrUmz3FrNJnkOjSOaWd2zMlSP53
	5K+YmNjM/KLrvdivDlwp3KtDrmK+a04NLa94wNnNF+8MJwOUS4R3Wo7N1C5PWMjj3soywruu2Rd
	blk1yYKOkruU/12iG5LZp9CYgqKWZY6JFpZhDLiVP8qM27bVh/V7C0ZwLKU+OIVmpowznlNJoh9
	C9jaZoej3sOg1DDtaA3GlHrRYLk337Mlq/oMOFEiyE3SAYnUNbJm7HNIwgvqqoNJz2pXBLOXsrl
	loX+L8xDZJzvik6JvdA1gjc8MQ7XJNUgcqp+HXb5UVKbF/EUIbt80f3lsD
X-Received: by 2002:a17:902:d4c9:b0:2e6:7c6:8d40 with SMTP id d9443c01a7336-2f47bc508f2mr28597945ad.27.1796997213130;
        Fri, 11 Dec 2026 05:53:33 -0800 (PST)
X-Received: by 2002:a17:902:d4c9:b0:2e6:7c6:8d40 with SMTP id d9443c01a7336-2f47bc508f2mr28597715ad.27.1796997212642;
        Fri, 11 Dec 2026 05:53:32 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a4c51sm19105825ad.54.2026.12.11.05.53.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:53:32 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-spi@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v3] spi: dt-bindings: qcom,sa8255p-geni-spi: Add compatible for Seca SA8787P
Date: Fri, 11 Dec 2026 19:23:21 +0530
Message-ID: <20261211135321.1183878-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210-rich-objective-grasshopper-f0cc9c@quoll>
References: <496043a7003917719f7eb8fc77ba4a8d22fc9de6.1796843568.git.yadu.mg@oss.qualcomm.com> <20261210-rich-objective-grasshopper-f0cc9c@quoll>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfXxIk2ZChSNeQl
 8nPxEHoH22jAsl5JhrWo+E6OMwI6+e6HymkUYGaPXHf0pB7BtV778dJRW9uUNjiUMYZGT6mLJgk
 oIBwKoC21irS6FQANClHkf83oOWBQfgjY35fdt7A0ttdsanc3WxjJKBkK+wfdxtUUf+oZNtKB89
 BuH1yDrwfU9DvD/Nuo4AlE9lXKrqC6C1IISw6WKIVd+3R7EIDC5q2kDbhrWggT7uEY3QIy7E238
 fIHTM6dG9Y64wy3SNGlBsQB7aoUHN8Q9q3YppZdoQ34QBtqDOOPqSJk62BaKBUfvnQEokECOepH
 t9QdmukqMs4P/HS5j7FzpBbbTc3CUttYe17Q5LVIZQRqpTuu9zMNau60BMFncYETV+TdgxeNQhl
 L3HETsoyXULg6LI+KTmPF2Lw+37NMn6I0aFGhRG1aAXI0E3iN1w9TEYh4DzTBngqFm/Sq91y3XX
 m5E097pYLXlS7/4kj7Q==
X-Proofpoint-ORIG-GUID: SPeNMaTOQUonqfo9pCPBnGceE-XyvTPE
X-Proofpoint-GUID: SPeNMaTOQUonqfo9pCPBnGceE-XyvTPE
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1c005e cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=ZznxuazA9NXHp0D1A7sA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfXy+mwrYRktle3
 gIXeen2KDvGlQ4MoqxBIK6wgAlV9w7dYVT1SaeQJxe65m1gvLw3YLrZxSzjzkGHFfM3236InBw0
 9i2JiD3p+MRwM8KhVl2QwUYl2UgFZtY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110055

On Thu, Dec 10, 2026 at 09:27:33AM +0100, Krzysztof Kozlowski wrote:
> You should have retract all the v1 patches you sent. You also ignored
> message from Mark :/

Sorry about that. I missed Mark's mail that v1 was already applied and
sent v3 as a full patch instead of an incremental one. Please ignore
this v3. The follow-up against spi.git for-7.5, with a Fixes: tag, is
here:
https://lore.kernel.org/r/73c143e6ad6c724d1a7a27c7a40cba5f89cc9e0a.1796993518.git.yadu.mg@oss.qualcomm.com

I'm also replying on each v1 posting that was replaced by a later
version, so it can be dropped.

Yadu
