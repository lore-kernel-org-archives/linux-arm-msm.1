Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798091759;
	b=rywbZgdxJtzqZuKA5FBp+DuIhDWabNaxyTyq1sJBJhUwb9/b+0SfPGZpGQdvVz5SzRR9
	 zqPdrRcLsOaSKJv8+T7EIvjI7QMNabzITryqf+ayd3bboxrNq8PcmDMdjYlLaQktdMlbV
	 evR/hnT4Jkll+2MbaZeaxc4OVeSRpKKN+17s539TCDF+0NjuWaPCs55vBFgdgCZbAL8dH
	 cBw7Arm6rDo7oHVyfPBF8kfD9rSfzJYIimm2ztgpRY0lAUspL+YiIlcMC8d7R7VVNO+zC
	 QBNbwijJ0HvPGAAsSifqwlhreQDXP91i1xVI1TTV+O2pWpWgbABoQF4e+U3oM+b0Bxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798091759;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=esyPvAPATQb+Nq6mRfr+4Ht+x7VZ6VcTupp+2lH0JtI=;
	b=Z0rzN05EMigBTqxb11Zv4C74mMpMjXzKtHIjH3GNdSTxwYczlBkhcOQN798GvOSen14W
	 38DfvObFyOFqyMJhXuJlFmzF8NKt6OZtDohIPomCOPdIso7gkhI4QoSdPm15C9gKD6M8R
	 w9fJNR7fvFtsOxd2nDWteGwjzZBfC41+Li+PAfhzgxlp5zQUnNCUZ52/bUwXeCXW+/zaU
	 l3B7MSBfa3hTQIfZA0mZHeVApacbXrbzknbYJho7JWJFYm/KAbHxHVfMtVzAJw2b9S1k/
	 9LDJG9ZJO3wUukJqFz+gAGplDoYl557/Jd1HVeeTBumyRxZoDXw+fLY7rBgAztdXQ/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LtEb8cO8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GSZPmfpt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04D21606A31F
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 05:55:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04D21606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LtEb8cO8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GSZPmfpt
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SltN805206
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 05:55:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=esyPvAPATQb+Nq6mRfr+4H
	t+x7VZ6VcTupp+2lH0JtI=; b=LtEb8cO8mCBLgD8g7VEjAAvMytB/PXUMurWEt6
	gnoFBplhArQoLvTcWcn6rixsHbfxLtHu3hX7DBRKyvFH8sH1WqOaeIqyCdliGCH0
	CKpUCcECtWfpiOqGWkoS4s8XuuowAFo+WjmuhbsfRvIjWbpA14RSW4VWRWbt3sXK
	nVYXPoK0nRXUdJaoTj+SnPXau2/45ltO0Nsv/NU0pa8dI9dDIgPrK9ThJaEyvr5Y
	wTKmCtMfSa5cgsNL9v0OKMdCydDxEwIL2hbyuejvZIsaosG57ekIVDBy4TLbUIu2
	xM7TwioLWZPOtIkoF73Yo1h903opKjnpUuD4erKC3NQDOs2w==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr9stbqcy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 05:55:57 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38aa164ef9bso1140305eec.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 21:55:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798091757; x=1798696557; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=esyPvAPATQb+Nq6mRfr+4Ht+x7VZ6VcTupp+2lH0JtI=;
        b=GSZPmfptgna7BCmj3H9JdmBaohKOjSfjz3/btT7yKF/6I7zmA8mmut/egGJWWstGLr
         s4B3LOHTScKASp2R0BdoIXBRpAK00MzHYEcD/AYw4hAkXcRQnJvsbmU0FM+Lr6ZnV2MS
         PZS0ocK6MvbNGF4zumjQCcak/HgfUeMVMMjpNeDr0J0xRO4AhD9jFzdMgYPTVFDLrTVq
         EjLuqtA6cem3tqXIg32AnBEDIdAaG85FMBfqqaph8r48Ru/UVUNcThuQjQXxwyOX4nnt
         thp2XBOJpjMKjPUA2X9vMhf284Jl6yCmWQ/MKoyz2CLBFqvddichpkHS1IHxL6qL2US1
         WwwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798091757; x=1798696557;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=esyPvAPATQb+Nq6mRfr+4Ht+x7VZ6VcTupp+2lH0JtI=;
        b=ALvpsFxaNZCmIRUrZ05NDXxWCCDP4m7nYNJFmXsynoBwiw9P1jqZSfu+j66Fo8P4Aw
         B0SJhzn/QKaUDXYLnxzjrDTLG2qI34SMBn+cR0J6HnnxK0lFtEkhulW7dwfjbFWoqfS4
         ZnFpPTFbKr+Ph3DhiEkjWPcPyoSdWtNajAihckYVBTEY04Nm1860nzYTWGgNO9g2BpHz
         dB+7s2SoZkIS0jwTiMDyqV5tXL73rovhbPy7DnS0vk0p6kdghk5TS1y5WPmpaQAd2soz
         cK2dGrOUV392ahXPAl/YMuAEf8jpLmTHJ0A8xi+Y3Q6838fbdj2yuk27IQzQNKESQetU
         zTJA==
X-Gm-Message-State: AB4q+uG6G4SpEn+2BNmk7QWojN+Z3nzNrTvmAd9odNtsMhqq4HadhHFW
	KELJrmXR4iwNn53VlFudpTs5AxnXzad8izBKtpADmprPj5KG+ZQKddcTSe31aRNoXOsBkD6lExp
	dlzepclLUCXVdOok8gmyplZM7GmypCBaVlhMD9THJHsqdUy7SYXK964ZMW7wGaRhNxvdvT9NFjH
	Oe
X-Gm-Gg: AZFdTZcZe5ciXGDyo/053zxRmMHhjfHyzn87fYX7henP6+KyN5oHasDKl6luH3wPpOy
	f4Q7A41VMo/EA/z0JCI6rUo4Rp6fYcTk0U0ktBvdye3HSidKsMNrIm3FgOk90AA2ujxOKtDnvQA
	dI/QOYH+mCXXTIKVDDP9da3ddfrfsaYsoUBKob38u+bFkmGHahBI6ztAntRE+07oQMAvKt8gZuy
	Z5hUp9VOZkKcQFSS5+aztaZeKRYy93AkigeOEfUHREWCLQhNeL+elAqStjG4KSjg65YVmsWVQ/1
	O/wARu+7J92BfIsYoxG5+wmvIug2y2NArHFER4KGxOeH3WpiGhCMzgu47f5hdzrJYuc8iTqDUR4
	76oe7Sehf4iaSXEUqTeVyZGs6KUOveu6LPkNyfxRs31XVCagQLXNG1ZGZz7prBtA4xCLPR9gq14
	EOzu6jo7OFu5gRRUA=
X-Received: by 2002:a05:7300:7312:b0:389:aa56:1ec8 with SMTP id 5a478bee46e88-38b27895f0bmr10621020eec.15.1798091756457;
        Wed, 23 Dec 2026 21:55:56 -0800 (PST)
X-Received: by 2002:a05:7300:7312:b0:389:aa56:1ec8 with SMTP id 5a478bee46e88-38b27895f0bmr10620965eec.15.1798091755914;
        Wed, 23 Dec 2026 21:55:55 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a30030bsm51160905eec.9.2026.12.23.21.55.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:55:55 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Subject: [PATCH 0/2] Add QCA6595 Bluetooth support
Date: Thu, 24 Dec 2026 13:55:48 +0800
Message-Id: <20261224-qca6595-bt-support-v1-0-a03ed9e00cf6@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAOSzLGsC/yXMMQ6DMAxA0asgz1jCFkFqr1IxhGBad4A0DggJc
 XfSdnzD/weYJBWDe3VAkk1Nl7mA6grCy89PQR2LgRvuiLnFT/CduzkcMtoa45IyMk0+ELVubDy
 UMCaZdP9NH/3ftg5vCfl7gvO8AMF2yeZ2AAAA
X-Change-ID: 20261224-qca6595-bt-support-21fac1145d0a
To: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Junlin Zhang <junlin.zhang@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091752; l=1223;
 i=junlin.zhang@oss.qualcomm.com; h=from:subject:message-id;
 bh=PwnekVCH15tiUi2WruesSlC0RVOkiGSoCHB2ybBATUI=;
 b=LLqIi08OpkOG4y/mauNdoD5slYEOIgG28Nfv9Mu0wDe3pFpOGCY4zi5mzI3ftXG7+JYklBH60
 hucWGj25O24CbAtxWC7e3hhqmG3dMm2NY/mTepAA8SUWdXVCpP9bgjn
X-Developer-Key: i=junlin.zhang@oss.qualcomm.com; a=ed25519;
 pk=ZA4/lUSk8PQ4+0CiVBCGwtV36u4sz9Xbuz/4rpeoVw8=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX25SW8JgrLlNV
 1zAFgEI5hazIxuRXiX4jjqxOZQjoV7bDyrbA1fapf71PpRijzyvqySTtJ3rEzS+jvtOBFx08Nof
 hW+FRUVZwOWGTVsqueIlSic+tu8ECs4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX0ROBorY6TsAC
 UwmdSTEliwWM/+o2GxmTpiHzlAf0fcPkPGLyQonfGje3BFyOQ0aEuFpj3xib2NhwPX/FZzo7IYl
 4Sovko1mqGxFGoBqB/OBlq46l4tLe0gOX13xq+YEFFdPpVcUHIKZqhr2Sk/FzU2H4L8q7QRgKhp
 FEjbZ1B55BYs02YHgw4adlNcOOnmxfrPmG+vuhMAARajZjHwWgJHNwKE0pURgY4R/ItP8YlFcHh
 ljLlFV/2By6frz7RL3x5N+yfh1gvpZt2W79OF2+gWV42vj14VHPqPuwVyFLWo3vbT+Hgc9wrbUa
 4UZ6Cawwnqkatz69O0kWeGCgpdd/3Hgeh/7hezzMl3lKKht0SKFekQx4fGyiu0LadudSjISnXzv
 HsnlWxXb9r7jwcS7JRRycO/JPEyEjNlqcbAhi1GTMhcneM/m3Mx6I7VVTxvuFKuXZl0EYOzSEG3
 jAi+INVEDSKlt0qSjIw==
X-Authority-Analysis: v=2.4 cv=Tv1zFzXh c=1 sm=1 tr=0 ts=6b2cb3ed cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=qDYLbBkia_Ydw4uMt0QA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: TaVJGdu3OVuW5lWQrFwZZywTghrqsiLv
X-Proofpoint-GUID: TaVJGdu3OVuW5lWQrFwZZywTghrqsiLv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 impostorscore=0 clxscore=1011
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240023

Add support for the Qualcomm QCA6595 (Genoa) Bluetooth controller,
a UART-based Bluetooth controller in M.2 Key-E form factor. When
the PCIe device (0x17CB:0x1102) is enumerated, the pwrseq-pcie-m2
driver automatically creates a serdev child node; no manual Device
Tree configuration is required.

Patch 1 adds the DT binding schema for the auto-generated serdev node.
Patch 2 adds driver support in hci_qca and btqca, including firmware
loading with the "gn" prefix and wideband speech / valid LE states
capabilities.

Signed-off-by: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
---
Junlin Zhang (2):
      dt-bindings: bluetooth: add qcom,qca6595-bt
      Bluetooth: qca: add QCA6595 support

 .../bindings/net/bluetooth/qcom,qca6595-bt.yaml    | 44 ++++++++++++++++++++++
 drivers/bluetooth/btqca.c                          | 14 ++++++-
 drivers/bluetooth/btqca.h                          |  1 +
 drivers/bluetooth/hci_qca.c                        | 21 ++++++++++-
 4 files changed, 78 insertions(+), 2 deletions(-)
---
base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
change-id: 20261224-qca6595-bt-support-21fac1145d0a

Best regards,
--  
Junlin Zhang <junlin.zhang@oss.qualcomm.com>

