Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097849;
	b=LNGaxJi+92+jHW82IcaBIqZ0YeGEErUZJrEz84OSHq4aymp5uoDEVG6HyprMbhR7sE7+
	 pHhEjzXsHpZDWUcl7BfkESKQWpLFDiIRrwb9YrRUNsfYcQe7LbBa95doG/FWq7jnMZHLc
	 9KtK3F1MyDf+pXClK9cEuoClM0jUWyBtXcAo2WfYQJDgQzgRgcHBubUoWoWqGUACuU7ry
	 qpDqABWQZ78vaaYeK+Iyx4BRKW/QYYjBjSIF5X1qstMZSieKZsTW4gKZRYFD63naT9om6
	 cUzbelEdylvMZ0sfdz3VBINilG1UC8PXBU1NqOG3p4jd37Y//+elo1lTCnFzvPBcVUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097849;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+xGxQAep59smtB9elWxDKKmLZNCCKaaCqcu1BLO58L8=;
	b=fUj96+f7S+Lzqj7Vj086kOKD8do4sZ2aw0YtXATzV2a9INsJnbzb9h/AFbF8fKPIXNMz
	 RRCbx/8Bu3DjNjg11WTgcQifSt5FNaKsrKy//i6sX7P1Vpl49w1IQcA5K2eKUQHSNHtwu
	 mntlcBd75ckHOE8AJN3Gt5jmzSjK6NoAYlZ/+pi7pLCk/kC648we1WIevhWBWPevH8wTI
	 R5P468KcjK6w+FcCXvNyIU3o5/S0HCTfhAA2TlYm4LcQXzgVQY9tfLxfXShhXT4iWAPD8
	 m/HODXnV6X3PbXSnp4yde0mntuv1Pby6CjmqAFymAj6qYy5Kx+RrVRa2NeVWp1avmCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PO8nf78X;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kYFtmcyk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1444606A31F
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 07:37:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1444606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PO8nf78X;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kYFtmcyk
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SLJn3367152
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 07:37:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=+xGxQAep59smtB9elWxDKK
	mLZNCCKaaCqcu1BLO58L8=; b=PO8nf78XtyxV4nehphtGzVqL1TBCp8JFGG49/o
	CL1fmW/0+ohhanelbwktPsJFPr6hnCweo5+hhLQ2VapdngFrA9Q9VkisOa2w1sSJ
	HvJjY4xc99fjZ2aiYzDwxJTcAsgjbiseUm6QE5cWAoIpLo2HUz4A4z6JhibbEb0c
	NQEJ6vIk2QbEmU45BnS8WP/ZxGgJU9tJGfYoYh3ILDe4Pi3g0JBlfdMxJKbnl5HM
	QqEk7GXCDq2JuhVDazDVNBvWc6MnW0B3PyGVR6OJKSVRdQH94N0bTHfZXR7upS17
	2Bv5vAmdgtWuOkSqJaTOpKotcCM/XD73G5ShxxnO9pTp8eVA==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrcc0ug1g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 07:37:27 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e1b177df04so1960643b3a.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 23:37:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798097847; x=1798702647; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+xGxQAep59smtB9elWxDKKmLZNCCKaaCqcu1BLO58L8=;
        b=kYFtmcykxNBtEF5t7fG9H7HL7jGviJZjikPIzp+GhxnltbkiQtFZUKegWj814ulPrI
         r90qRoou/xWevjujfvYuJbS5y/aRFxtolnZfrFxDsJssrvySTvau4Bd8QD8w9rrQd6eX
         TWKJj76+PALrGy3WjZKqbjk7ulJ8MgogHPinL89PyPjgces5fRPqdQsxtzFsTbofJxsh
         MOxzMN5Z+T+SJPeVnJ8CTEqJW2GinKZOMeUoY+xbVhLSGozBFmZRM5V4KitPKbO3CZqx
         zgclqkPHaSiLaxvTA5PRVcNIV10yljM9jmh1F/SbcocIeblF/ghfWof9Iv1ibRgfRFjR
         Rfag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097847; x=1798702647;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+xGxQAep59smtB9elWxDKKmLZNCCKaaCqcu1BLO58L8=;
        b=JwclHFmR0bDOMeiGUfMiVAIu4QxrfkAxnOdKLoysd2uutcRWecUAKNnwNWccL+b9K9
         Q4lg5IsBvC1O32F6g4S2VdkQfTqEv6RdJYjvKJdxzimDMfjH6wDkm4h2jn2WlFj9aET6
         ztFHXrGTs2a+laZjVCncDGZOSMbOMxa8+rwkvMhl//4y+ceBB/QZwKj2eDQfEoPLb5M2
         6IaeVGMka1h4AOiViw5AJgRj8oKTmGRa2zoA92wCtcjvH5qm5NqfEDCWqA0qdo0fHMSX
         4v3SGG39Rg8EmxByvDepqhIlWRKfZWpTb/zURIL+5CDMe37GzM9agZWqfEfLPjZYiC6f
         L49A==
X-Gm-Message-State: AB4q+uFnbZke6TBkujMHDeFkMAbKB4+9io9KNoO1QfwU2yXLjuXe8CKi
	RxQ++UADx6KSdTrW16NJM4yUjE7tRn8rfJPNbjw+MQ43k/FdPdhhXOdl8G0JGGN7he0Lmoxi3hj
	E+ieuVRj7gXCaK7whBy4OKr+hNvvbcUbHIO6F3Y0GH5h9cerL0b7FfEfl1j3NGe3Bs1zt
X-Gm-Gg: AZFdTZco5yn8TuC3oz8lFefCeFjEBfnFaXRUHTkSs8XCMSrWAuquvHs23hVW8gs7/hz
	dcBHNWaSeHGNUC+fLLGlGM9c8wmjjgL72C5BjuRFLOj5LqJpKO/M5Z6OLzSUET3aQB8Rsc9QjNM
	/uLV2nEzWPwwS0CvhrRBGeS0Gc/YezqGNgxZXgJNo4KQZ/W9cY5RXZ3bUhHpH2BWe+Y2wgTt+0X
	cD5CxAHaWNwi+PT9evB61byCARjKrG75Exgn9UdOTf2wCP7RL5J0QrsYlNr3R3jB2TGXgjsbw9L
	mIfBveH6QXJOl+GcHRWoC/Fdy23HrPNlxq0EsMKagukBEcLDWT393BvGcwQ+q00Yapxvj83zvP9
	K4JhAyjhtsBX/1WuEnUOHdgIr5ac1JKyYJWdxJ+8P5gy//QzcVqFdeGr8b1ZYbA8ZZA8mpRuMTx
	oMmnazutcD0nV3Qxg=
X-Received: by 2002:a05:6a00:1c84:b0:8e2:1ff5:130f with SMTP id d2e1a72fcca58-8f274dc8750mr6532639b3a.32.1798097847014;
        Wed, 23 Dec 2026 23:37:27 -0800 (PST)
X-Received: by 2002:a05:6a00:1c84:b0:8e2:1ff5:130f with SMTP id d2e1a72fcca58-8f274dc8750mr6532614b3a.32.1798097846472;
        Wed, 23 Dec 2026 23:37:26 -0800 (PST)
Received: from hu-junlzhan-sha.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626bab2sm12603126b3a.34.2026.12.23.23.37.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:37:26 -0800 (PST)
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Subject: [PATCH v2 0/2] Add QCA6595 Bluetooth support
Date: Thu, 24 Dec 2026 15:37:18 +0800
Message-Id: <20261224-qca6595-bt-support-v2-0-7c2117cba675@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAK7LLGsC/32NwQqDMBBEf0X23JUkVcGe+h/iIca1plSj2Sgt4
 r832nsvAw9m5m3A5C0x3JINPK2WrRsjqEsCptfjg9C2kUEJVUilMpyNLvIyxyYgL9PkfEAlO22
 kzPJWaIjDyVNn3+dpVf+Yl+ZJJhxPR6O3HJz/nNZVHr2/glWiQC2u1JYkhOmKu2NO50W/jBuGN
 AbU+75/AQ3dzqnNAAAA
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798097842; l=2000;
 i=junlin.zhang@oss.qualcomm.com; h=from:subject:message-id;
 bh=DlNu8uvUQ8rDnfoiRwslqtFj5fVWtyPmHPzZbdRUm5M=;
 b=3I8vYqzW/Vewy2DVFQic+EdnM+pifkfQBQf+4sz6Vdf8cdORQn8uvjxnw2We2k8sJf40df03a
 matmWYK7pZ5AiJS59n4l3LMMeZsUgCeKeMi7Jk0+D32OaJaIeiDW/o4
X-Developer-Key: i=junlin.zhang@oss.qualcomm.com; a=ed25519;
 pk=ZA4/lUSk8PQ4+0CiVBCGwtV36u4sz9Xbuz/4rpeoVw8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyOSBTYWx0ZWRfX3c82Iwrxka1s
 i+y7XrYJ17+O2uT1l9hi9o9AjSF4kFXLDnp1LS0gpuPKEKtu3zL+Vb9FXEpl996pzmjo2n5crsl
 eIrUzESrI+W14RpB+i0Qmrv2bz9NP1hjWm9XX5dbHFibzZp92YS2T/fE0bQGlqANePxtRVHYDSP
 OqFDEKV4zaUDvy57rwZNH4gsWZD/v8m066mougfog77ljj+x+ESCE2Op0QNhTRvmLw2wgGyRl61
 Udia5zgghb7fMf5I+AVKvkrCEUYwIP19WEO4ehLaoT6PGkctROq49LXT4nbmASQyNFSxicE5OfJ
 vw64REAXnT5nhun/LxvOzGWqn40yA5vHzpoLTUfyVW6G01Bs6FkZ/HblFasUkn81bKlHsGxalOE
 5LN2w4zAHmge22kQw08gPKxH0iWJyzSp9H+PbGoWzlLZZhFbe+OGa7zheUe4NX20q3ckOvWlknr
 PFrphapsDgT89rZ9RAA==
X-Proofpoint-ORIG-GUID: bKW9-Uzj60f5O38kgXVNZO3UhzDyUtiV
X-Proofpoint-GUID: bKW9-Uzj60f5O38kgXVNZO3UhzDyUtiV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyOSBTYWx0ZWRfX5a3h1brf+wNc
 dzHY3zcSqXKzvNLJjmanoTUAzv6C6owl9SwGsHpxPaC8kLMbJGtr19gIKpbFDA1FIz570WNyxSu
 LbdnWO2XVF56TffuR3vn0imQxeCwQhw=
X-Authority-Analysis: v=2.4 cv=B9QsQ+tM c=1 sm=1 tr=0 ts=6b2ccbb7 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=Dei6p5SHAAAA:8
 a=pGLkceISAAAA:8 a=COk6AnOGAAAA:8 a=qDYLbBkia_Ydw4uMt0QA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22 a=FO4_E8m0qiDe52t0p3_H:22 a=M-Yerj1wOn-OpK7r_3ei:22
 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 bulkscore=0 adultscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240029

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
Changes in v2:
- Fix dt-binding: remove Linux driver references from description
- Fix dt-binding: correct firmware-name (NVM only, no qca/ prefix, max-speed 3000000)

Link to v1: https://patch.msgid.link/20261224-qca6595-bt-support-v1-0-a03ed9e00cf6@oss.qualcomm.com

To: Bartosz Golaszewski <brgl@kernel.org>
To: Marcel Holtmann <marcel@holtmann.org>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Balakrishna Godavarthi <quic_bgodavar@quicinc.com>
To: Rocky Liao <quic_rjliao@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-bluetooth@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Junlin Zhang (2):
      dt-bindings: bluetooth: add qcom,qca6595-bt
      Bluetooth: qca: add QCA6595 support

 .../bindings/net/bluetooth/qcom,qca6595-bt.yaml    | 41 ++++++++++++++++++++++
 drivers/bluetooth/btqca.c                          | 14 +++++++-
 drivers/bluetooth/btqca.h                          |  1 +
 drivers/bluetooth/hci_qca.c                        | 21 ++++++++++-
 4 files changed, 75 insertions(+), 2 deletions(-)
---
base-commit: 0c7c851510a20a7151e0df64861ed380f17e07dc
change-id: 20261224-qca6595-bt-support-21fac1145d0a

Best regards,
--  
Junlin Zhang <junlin.zhang@oss.qualcomm.com>

