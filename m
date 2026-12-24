Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798095748;
	b=rCqeDyfVA45Hf4NdDwM0+r/2z7daja1EdWYSlWmhFnMaX9ircmKJGdN6nrvgW3f5PxD8
	 aF0UzA29vhKDPrnkMXN7MvJj81Q1qgU0hU7+ylbezXT3Ef3bna51FNxzbpJRs9WQaTmtd
	 mnQEpJO4Y+/1k7rtJV6cH7nhZSmdMZhFDpCR0CYs25s35j67GxhtxxKuCRk1QSloD/QxP
	 85Bspncnq1CDEBQ4T9wb5hVa6EBOL72iO7a7ib1EDvu4ikO/v8x86qUjxmRvPvG8Tmqkd
	 1tPvjl7Ikpsix06obkm3eA5HVm7/MQgKtKE3eKNuGz3+tBO18Gm0lie8ZeOhi6yft1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798095748;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=E1dv30m1MXoUP0f+wHdZZvxOkWOU3Tb6XAc2oQSlRZQ=;
	b=Gqw/YGOpACy/l5Lk3PeifP3Mc1fOTKbOZOE7J3rSf46M+HBuv6jMYGgC9FADdBslh7+W
	 4mY9r/AKQbOyvtOeulFrfJRhSTwpzKse27oAGoEuHwPLifFI/BtqRAWHCyB9LwrD9hcHB
	 nu6FdOb5DPnlx+jnmU0pm71/c+6hVfkETD0XClBKr1k+qUqOe8efXhr1Nc3dG4EGzczTO
	 CGggyCCR/YqBN7esOSSiivC4x2y8brUKOWA6JNNhQ03GI6V/Zfnkttl8daqdzWIgKLMHj
	 l3NQoNb2ehfIVg6mYKK205ugU+spQSHCKzbPysQbC+2SAJPEehwsuEdd3GJzcjoCMng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lXowvvXs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eFYrYRMW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ACD5606A321
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 07:02:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ACD5606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lXowvvXs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eFYrYRMW
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SS7U3721996
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 07:02:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=E1dv30m1MXoUP0f+wHdZZv
	xOkWOU3Tb6XAc2oQSlRZQ=; b=lXowvvXsV6gbw7CwwQ3w9hQP3o24pyZc9MUOic
	4UEonU9KelwHL09BAqALvnAthSyLqHA/iBpdb/iS1dBZr8xKn/uLVOto86+9H6sk
	/xOgba7932TWNWkz17Tty21RPrj78hzEVDada6Z+KmyA8WOmKGwGhA8fzhoAkQRm
	5MiFou/psEfwCyWKaNrrp0g2mpFQo9OGE8sdCKPSydFCajOYfhSpl45XSmx+2zM/
	i9V49RsCmfDpNgsn8JwOgpIXcdM756pEK/TIL8/pHGMbjPduziI4MsRfo8rLUyJA
	jMW7P2XloZ+y6fairklQlLhf4A7uEMswBjUDvZoIUqhAaQLw==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfbctqff-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 07:02:26 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce457ef96a1so1083652a12.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 23:02:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798095745; x=1798700545; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=E1dv30m1MXoUP0f+wHdZZvxOkWOU3Tb6XAc2oQSlRZQ=;
        b=eFYrYRMWxD88fEleGaKrbMwfWOt/0cf6kt0s+kkDyu7R08IV2Ca5lxTEfgHtKKHQbE
         EI7tTjn9wXbpOGf0RdYdbbDCfpeS7cIJqqhq0+ouaPh6kh6sSCONzZoo+xGra87HJFTo
         nYKE6QVCzja1yNSTR3WXlYJc4+X5II6Q2nkmBCOtZskeUuSpQm2YjpGyIacidzzXeRM8
         KGwYOinv7DUYi9I9Z3w+ufJsQ2adXQYNiQJXqhKbzue/FbeRkpPkrExTYz2CNxfIZ+a5
         RJgBuW4zLJqz/zKdljFpNEvzA3fatqKbpP2IwLvTbqT60Lbq6AB1RrlQ4FSNRTVGV4lZ
         mtEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798095745; x=1798700545;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=E1dv30m1MXoUP0f+wHdZZvxOkWOU3Tb6XAc2oQSlRZQ=;
        b=fdImuSyJwDifo22FSl0LoJz9jrce6dpgqAY0jgxNUocJjl/Yyqvb4Ks4bWh+QoRD1h
         hR2IZf1jAUbR2qqO8aq8TQkyofihuD2Mz59WvibXsYKkt4Et2Mee2KFMj2zjLS6pmZUp
         7nkaBn8ptNZVhRTPImaF1ZPwH4JzE1e+xpA6U6c0XNhzkPreUIQiAccxoXPgQSLtQUS8
         D16ZmwwYCOQnDem02hWLyGipW5KhI34VNtlP4BKMSF/WPh21MI7762zg7fuipSGbxNjj
         HLgYgBpo0i+eZZQe+6Hh0o44VQ9yzK9s6SXqXt8nmgo+2xPDVlhF5910XrkYNKq46g6t
         zstQ==
X-Gm-Message-State: AB4q+uGmqCk867eCI/vV25AwZJOFJcM3oCXHZ8IKoYgG+fN9SFXT3pAv
	6fRucntSLJezMojGxtNyTf/lJU0zKcs0OmXM7D1iM2bN8jBU9wRJaVOKhXWtYUP3HRAFTdLXqrq
	iHRl0YUBTBq7Jk6rY5ddUp+hvpzxIEiRUbkCpqPwNaKrmEBeqCD9v7cTcvZFjmseycxCN
X-Gm-Gg: AZFdTZeO9G+zhffJlgKzmxsqwAsYNEU4xucAEQTNzXckqI/ISvvoH4/gM/GR4565OdA
	Xs6qpMUYM7tFJC1GSKRUZqDGPhXaK4VqljT9jF86fqLx/lzEAWxp8PjGbgwZM9pG0x9IiFck5Zh
	GjGk7gV4ecIX7GCr94iGq6TlziW3jlIo7/lT7K8jVKSQhT0idJ0p5vJ2d8g+K4xDnY/7DBMBHwp
	aLsrLC1oO6xqTLWsaIIOt5gt9M0HuzEEewGHWECyfvRBwULVUCoE70+2zTtIkCBpK4C8pLE6u+K
	DwJxbguJpVnMF6ZIJcYlvkxuusqgOMcfDyp9kOgN90x0GOTzyDCU/KDTZKHCTgS88Lk2bKpL7Kd
	/nhsvR6LeWqV5xKAYROmZF96iExOgJgXC71alxf0TuZctcEAfOypycrHonJkticgfjtK1LLHCt0
	szythGRBMzukeKgw==
X-Received: by 2002:a05:6a21:610f:b0:42d:6bba:ed3c with SMTP id adf61e73a8af0-4306c77a7dbmr6341047637.31.1798095745328;
        Wed, 23 Dec 2026 23:02:25 -0800 (PST)
X-Received: by 2002:a05:6a21:610f:b0:42d:6bba:ed3c with SMTP id adf61e73a8af0-4306c77a7dbmr6341017637.31.1798095744826;
        Wed, 23 Dec 2026 23:02:24 -0800 (PST)
Received: from hu-raviravi-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d08f7c0sm13001120a12.1.2026.12.23.23.02.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:02:24 -0800 (PST)
From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Subject: [PATCH 0/2] ASoC: qcom: Add Seca sound card support
Date: Thu, 24 Dec 2026 12:32:04 +0530
Message-Id: <20261224-seca-sndcard-v1-0-5591d3c2f757@oss.qualcomm.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAGzDLGsC/yXMQQ7CIBBA0auQWUsCk6ZBr2Jc4DC04wINo8aEc
 Hdpu3yL/xsoV2GFi2lQ+SsqzzLgTwZojWVhK2kY0OHsESerTNFqSRRrsokYnY9hOucAI3lVzvL
 bd9fbYf3cH0zv7QG9/wFRnkZicAAAAA==
X-Change-ID: 20261224-seca-sndcard-dce201a849f8
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>
Cc: linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org,
        devicetree@vger.kernel.org, Ravi Hothi <ravi.hothi@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyNyBTYWx0ZWRfX8SMR7qV3fJyX
 RvJM0Trl4MMDWIo1BlrEQIHvPvDAGpCqHBAGdnkzxcGkIUSLXiE3CZuAUuGGbD6OsJTpt1DlXtU
 O0Te62xL2/gXuUFglM2mpgP6GXtUe7o=
X-Proofpoint-ORIG-GUID: yHvmBAvmz47-I0TDZFBtgGviVYxbYIQ1
X-Proofpoint-GUID: yHvmBAvmz47-I0TDZFBtgGviVYxbYIQ1
X-Authority-Analysis: v=2.4 cv=fp9J914f c=1 sm=1 tr=0 ts=6b2cc382 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=BrPW5F8kOPuCRXxpyPAA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyNyBTYWx0ZWRfX2e2XBG67LhpH
 0taKjcF93Q0jEFEXmUsoafV6d5Gu3OmxyDpE1/63VgNbTK6rcDj5Wa1CGjMAj9sjf+vUpHgli7K
 JX2FswH8yfbF/2J3rSCVmbXVJjky9P9zku+flEUVaHpzksd+VUxzSLgUREBByQVQmRdmr5UTJUi
 rnHuxl6BNFBlllFgJlUjGhIJ8e68ZDgre9ORQf190bwRhwgE9YRLoOKMuP3X2TcgGQ9VoXJnbn3
 GB1E4HRZLAt8DmKYgLDWPk3pisAixcxguXwHNMRBtIOD3eKy2kOne4c2EMD+EgvzGVdHBbeyn+Y
 HjavytpvPp4bID1oUaTHbU9oxiqM0/39VEZfNT+EnV2AyO+xM6B1XsmpingbN8cTYSpGp4DlPvz
 tEA6i6PGxP1oa2XsjOqadgmoyUbRmMSL7EUP2CV+Tr0iGuJdA+xi0G5EpD6JF0J5N3lUeoz/nSz
 lq2igP6aG1uf0FwG3rg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 phishscore=0 spamscore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240027

Seca is a derivative of the Nord board and carries the same audio
configuration, so the sound card support closely follows Nord.

This series only adds the device tree binding and the machine driver
support. The device tree enablement will be sent separately, once the
binding has been reviewed.

Patch 1 adds the qcom,seca-sndcard compatible to the sound card binding.
Patch 2 adds the matching platform data and the of_device_id entry to
the sc8280xp machine driver.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
---
Ravi Hothi (2):
      ASoC: dt-bindings: qcom,sm8250: Add Seca sound card
      ASoC: qcom: sc8280xp: Add Seca sound card support

 Documentation/devicetree/bindings/sound/qcom,sm8250.yaml |  1 +
 sound/soc/qcom/sc8280xp.c                                | 10 ++++++++++
 2 files changed, 11 insertions(+)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261224-seca-sndcard-dce201a849f8

Best regards,
--  
Ravi Hothi <ravi.hothi@oss.qualcomm.com>

