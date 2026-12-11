Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999161;
	b=BrgRmIoulM98CX6wxAqqDrqMy03ASVNmUKlplcg8z+MN7VFausUOdEY/NFt9RPytFIfD
	 TuFX/9C5TQSDpPdpYTKVcyFlh2TmYTf1QqfqhJzm4wyMoeeYR7F/IrSkGDRgiVa1s4LK/
	 +QLSGQ4zYjZqYlQwRiHBuX+Pj5UvMv+yI2i3UdDNo3p8PkR5Vi0F+Y7bsPEYJiGDAebLH
	 GIK3cy0uahlFSUpcOI7EuFABJ64naheInTyOd2J4XV/JXrhD102zBew3yAcTffVXbc3ZX
	 LzeBtzrY9HFS0vsLmud1RND4CiTjQJwPaFLq6tYYiQBVZPYgmjSj1W75zOjabFL+vkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999161;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=i/KjR3XlimMHa+GMxY7miVAaf0hguwki2xaR+FxLO6Y=;
	b=b5+2hh78QCHv2u0uAfalWFshM/UWUOg22R4WcE71l9RZ5Xkd1t2X9ed/NNJ1K5MXyfrU
	 mcQgFmLehseDkW9l2jp2N/ZaoE7qRoOQevE539vw6Ms6fMyGlpOKOwSBbrp4nZIJPU/6V
	 R7IWVYrzaljFDaZEcfS8Sf4LqcpBvpu+GDWiCIIH8ZFT7ZpkTNFRFdNGEoDUHYziey2mY
	 QL5rswUPiWn93A8pa+MvuMSIks5+JIjrpwgXi6cCTtgGT8P8knIEbO33zjKyLKEUvsJK4
	 yPCbuiOjnp6wkCZ4N1rHsmJ17A+0VHnzb5JA73D7+yDhKcLJbslV16bxdkP8Ncx0K8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FY6uai5P;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K6dxUyZT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8E40606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:26:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8E40606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FY6uai5P;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K6dxUyZT
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pHbL1474265
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:26:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=i/KjR3XlimM
	Ha+GMxY7miVAaf0hguwki2xaR+FxLO6Y=; b=FY6uai5PGrSpYcDhcJm/gI2GczQ
	r2gNF9w3bkqL0lLEJ4KcUNTw1jh6hBVhfDTDt4Zp+7mmPT9CgVYMiZxw9NuRxGLU
	mn9/Sh+UR0e6AQo+ORbW/KWv+9nogRVvlqeaPZcw+/jJWAATUSNm0Jeafjdgz2NT
	dCyCTyxrTLOSLHf1Q5UDFo2gm2XiuZkp22u6hxySfRT8jHektAowZZRa1kC44F0I
	NICnAj5FYy+2i5p0X+LHeLH/dvesHm8RDB0aSWoOSwkyfeWnjJy8PwxjMVYLURWs
	X9FPiWcMRALLeezRYB2+gQI6vVKrazhco777IDW7+MxPlBe6x8Dveq1sP1w==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf1ksv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:26:00 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f20dc236b7so10456255ad.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:26:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796999159; x=1797603959; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i/KjR3XlimMHa+GMxY7miVAaf0hguwki2xaR+FxLO6Y=;
        b=K6dxUyZTiodOvEuJvpL7MIKmMT26lbWNyusIJtFgtJpZAfzd+vx5uizXKtIEN0bTSb
         tXIGWbXnnEMAyajNnBRMkatSi6ynugI2LYf43y4oStRvtfs/8E6F2Fg/XukZ0rZ+rLN8
         XmfS33ZB9NhfwwNLN7ejoXXs87pS4T+Tj0NSkpfA1Oywc9LV8ZU4FB36lFJXLMuLZQFK
         lSAkdgYU0qkT0SJQmka+ATMxP5AFhNEWamA39CgtLjj7P36ZNym8zzq/N+MAE94Dts/s
         LgseI8AOfTL6TWWKQKPbYrsSfxd9XoF3vBaUfY/iLFF22JQtbqkBX0ReY4AwnZUGF+kj
         7g6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999159; x=1797603959;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i/KjR3XlimMHa+GMxY7miVAaf0hguwki2xaR+FxLO6Y=;
        b=Q7bQNphqPCgN1njrw57PcBBGo9JBz/Fx7YQJ8NJqEUrhq+gRvzK4ochmBjAmZ9WhhK
         T70eyQqMG0aCW74flG7RcirhB6IEGr8FUWJqWzdqjPx/Xg1PmTkAZWyGmeJmB4+MJMpR
         JImtd9ImkNJye+YRI6Cwdc7zDPZI8zC95Pkl2BeKNccS1Z4OMoJnbpwf2P/i/y6QIGEY
         mJzXoRfkdePLbUPduHG+uH1yvgXzlRRJCGsB9+OdGlJLQehAWBZ0hwbQwBwoLS4K3fo0
         usgeXPHoTpFv6Il5Hi2XChTN+e5raIFUwSOqY3Es4YR4EtIYIfFANp5v5h8A+XqAEh8i
         /Rpg==
X-Gm-Message-State: AB4q+uF1FIp8EO8BPg+UpVheFwTKJdvo+rG6Ym9kcOyb4xLMUJruheNZ
	d3YKOzgFM5+blawaD/dAOoKjIecPAKSy3wk1lRtJrB5SpaHoeVlDhoBmclES4I/yLc/eKfweQrr
	DfUz443OSKPcd+U+xR+lbm51JaFDA2gBnqnXkOhdOpX+U49y+n+PmnBP9TeGA8asGi6Ws
X-Gm-Gg: AZFdTZfy6lsrJTAr3FBhXv5UVk6oz43xEax4z5NfXoN07ugdrWysf4PTMhupZfUPp0M
	4bpMzwilKZ84JqrMSU0VIFvkZTBRrerB6oiHG11lt/y2KmJkwVpyWSBfnO+59B9CsIK23v5Y/BG
	dBx7ua0IJjRNFMpXi8F8IKf7UzmY8gfWHHubXjIwhLSxS9SfMgEEWBD0adz4AzRrosGQZWb/Juo
	JcpDtqGFpc78Nr7Ny8q6jLdnw3njX58CALX5T4PamkLUnHAjSJHcMVi1DS9xUtM7zhwKQBHuxZD
	pPbKmhKjvks/cfhvCtW/Irbp9yXZdFNmQ/yCewtV0v1/a8zsSqtd3LDzZh8/vGBaaBdFyxQmKiY
	fHFg5WBx4xisotmwENS0LN05DRtg0XplTZ1s2RYsdRzuu5gBgDCWOSn0wqKAe39kLHzXj7PPegL
	Tmqs5b9G7cZI4+4/mTBD9aI/z5wpO8t/+3MCE1u4Pz6bxKffKmxA3uFKs=
X-Received: by 2002:a17:903:1a4d:b0:2ed:146c:cbad with SMTP id d9443c01a7336-2f47bb0f5c1mr29896695ad.19.1796999159329;
        Fri, 11 Dec 2026 06:25:59 -0800 (PST)
X-Received: by 2002:a17:903:1a4d:b0:2ed:146c:cbad with SMTP id d9443c01a7336-2f47bb0f5c1mr29896375ad.19.1796999158729;
        Fri, 11 Dec 2026 06:25:58 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a44c6sm19723105ad.52.2026.12.11.06.25.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:25:58 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH] dt-bindings: mailbox: Add Seca CPUCP mailbox compatible
Date: Fri, 11 Dec 2026 19:55:53 +0530
Message-ID: <20261211142553.1238359-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <5bfd311f596ea5945b7c2251199d2d0ccff41133.1795517617.git.yadu.mg@oss.qualcomm.com>
References: <5bfd311f596ea5945b7c2251199d2d0ccff41133.1795517617.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfX3srnR+ol/Oh1
 Zy8LxsWAcOXQaHMymiE4fTCozQKECg7v7QOMp9SKXpC98dta2+/BDOfTVCZo2vjR/9/g1u76Rfm
 oggr3jL1O7I1d3MpZz1UkQVh/7uB83c=
X-Proofpoint-ORIG-GUID: 997p6un6kbr3fnWuL-klE9-hrnlGyg0z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfXyYAgsVgzYgy4
 ZQBTqvUdyEoHxNNgbXW7SMcCs9udcGv1crHqTo1r+fnkPm6dpa9kXmLunQTMTdkNCFp3zbRhIEM
 flNtS7votJrThvGzHDznTfA+cnwMJLb1r3jUp+ygI7hRCkwwV6GBLpcGfcej7kMg08Fv/VoK9Hf
 HnFTbe20Ns54BPlDA1LiE2dH88pjKHgRScTgsC2pZnVGw+WIXMns21o2ql7nJblzC1UL2Mhd4+5
 Z/UlbHhPkSExqdLM60HYKGwUhoi1hAz0bvl7dGsjnG+EkfZJMC2N/DD+26pKiVuY3do+eBeRjzb
 +WoylFH99tOmtmkwwRe4GD9ZjOutxkkgKMWOffk7LhJuOvPpYKJ8XVrZDgwifT97aOSrFRC7LvH
 hp8ZWK3TxTaDSzef7ctgCIzBs+HHKNWn31voLolQFkOuDLxAfWD0t0ykHzbSLXT+xcYrVvq0Je+
 hLn7Dg/z/3E4i+za/6A==
X-Proofpoint-GUID: 997p6un6kbr3fnWuL-klE9-hrnlGyg0z
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1c07f8 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=nMnFlzKntiaO6Jat-1kA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110057

Superseded by v2, please drop this one:
https://lore.kernel.org/r/cover.1796215830.git.yadu.mg@oss.qualcomm.com

Yadu
