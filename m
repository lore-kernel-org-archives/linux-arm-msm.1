Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866460;
	b=sYQ8mHQgl3Sq/7GM/FHkXr77wkvAB9Gp4TblBKbw3glVjJ58tz2xTRAKuOA0WiWt04tQ
	 Y94fvkNOKqFDKigfFLYVrQfaXud3q5cmhAcjfk92RAWsfGcpg4yRXQufhFX+tvLxrxKug
	 PVXL1zdxphEQmRQCaNy2ZM4RD6RhFMxkpplcGWbRKNNe14y6jRi5F85M7OBQDSrpm/e7q
	 zwa2gcr1CWhbkMea+xPy77I7RugCJcL0OCnP80rXxJrvSCqcUCK6DxBQ7nuzz6Y9WEMc+
	 PqKvhScSXuZzQOpnsfZEuKZ1RcaUgnNqLqPuS9fp2YnDkZopneQVaprB4oikPBJsCjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866460;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=rsgeBkYXw7g6I/gLTnSOGuxcfUANaLu3FcU7synhbn0=;
	b=K94dFfbtTO3PU+iiESHha0d35tdhbaeiRG1NblT0+iNxtTT2KvMYyBqpuNbeL/WoDk6j
	 DwXHf0qGJh2BhKoq0u+b5jlE6/H8tTKeVtA2imedliv2QpVt7WptKwvQaBoHRG15ccSke
	 eXEtvrdhwCTGS6sIfljZIkz2h7zgoBpWvuMuWgZbF4qLGsag+R8lcdV1fxQwLhwbBnWYo
	 2WZBdXEjYpg2/zlF7EHpOKAqDIsGaJERJN6wmFCHGqEap2ESrIWOAWcH4KFJ7W90WVLxk
	 /2Swpg8wt/5sgZ8+bHNA1F3qCuyKGlMy4Fdgw5Rsbyk6nQVrELtqJVbsJ6R8QVHxt1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jjclzvu7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S8XRHYoX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B83D3606A687
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 15:20:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B83D3606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jjclzvu7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S8XRHYoX
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUvh42924276
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 15:20:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=rsgeBkYXw7g6I/gLTnSOGu
	xcfUANaLu3FcU7synhbn0=; b=jjclzvu7MLsZhULYoy/x3wbHnVxFeHFNuuGdSQ
	Qx0hTlbeD4zjPXOZ3auCIJYKu747125maz+vtF9edeqpAr/q2ljEecgI46Ui4X7S
	FzQPMS3n67lta0ER/NdRzQOF+4qJqSsZ/TLbrQBGf07+9vo7R6AGRyt7Qlt4Kow9
	81UeWVg3aPEAPeSQSqTCuzxPWDZ2Zcrt7WronOEdMFElAntEs9BS1A3UEmSuRy1E
	3ZlFPJeslVqK9xsGJcY+FJY6JAfzpcWlIoYueQd+M5+rttarHIiZotfgvaLxiPg1
	CJ7raUxFCOxq8l3PUpCTQbsT0Uj+WzMjPwE1p+TDHKm+e5IA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jsp53-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 15:20:58 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f4d184de76so38869625ad.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 07:20:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797866457; x=1798471257; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rsgeBkYXw7g6I/gLTnSOGuxcfUANaLu3FcU7synhbn0=;
        b=S8XRHYoXpSIzXwurFo7VgtyvuIyubMTUsCYhoge0tGVbOhgLsaSPkhVRxGxMVozosT
         RIuaFJ2ORUyGG5td+K/pkHUB+En5lyW0o7n5LnbgC4y76Kwd5dGcrtxdBbWCHWxf32Ve
         nDwojGNCzDLBN7JunchbCP7dgM1fmWAiXeJWCi36zSPymkDSJEKNNW4KThBW8HASXQdw
         Etpw6OkTZMK0xyo8RSpLjVec/lYRaIkp3SRerUpk5OfubviRgnw/1ls/VxYIb6iIfFZe
         G+N4BgZabTaqvTVI2iYtbcXQvSASDzqczn7Vv6K1E/ibGYIsxhS4GJ60kPB7WtkluHrM
         G9YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866457; x=1798471257;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rsgeBkYXw7g6I/gLTnSOGuxcfUANaLu3FcU7synhbn0=;
        b=WUK+6ypGG5xAXZB16tj4aNd3EglOA27+kL9jPKYjsl+vq2Iy7pUPPQfAZCRWbnZ/5O
         2EIz/O+fWLwgpVrg2SMV0gy8NeDRBnOMN79BaF73TMl5AGcsipyLxWk1AZwlQI/G8vlg
         ezuEDvcqryXJ9mJuxM6eG1qc7KyhUUbjLDpFH6R8pVrZb8n2j3rKiBdy3TWLt0YdPvjU
         G4Xsz9HyczwoVVhe+BmhQanH70iiStKcYxYhDFz1Cx/yyZTxMMcKbTkDUyUGCB20wMk4
         58gOqhfgp9MUVhg9Fv2ieGo/5Rl09ziWbE/LUgkdjyPD4LAJLBAZ+LwM5jnYQAFomzda
         Y8Tw==
X-Forwarded-Encrypted: i=1; AL+hErHbROiZEhSi99o0NE4/2xHDcpHtdVVhxRs2sHSUbwfWH48mxCyNo7EcVHwDiFbsK6K9G3YfPSE/0XluIw+P@vger.kernel.org
X-Gm-Message-State: AB4q+uGJvaTjeNR3QUz2DO+PKbIxg/1/BLTHpMfqK4dKKGdG6PUg+/QP
	RnArJOw3+VgpST7ZDxlc0WTwdKMVN2M6+bVi0tSrjUBpud+KfreXGN7vz0caJDTGXhwSpl88tKx
	YXKefEXHn2uAha7TZzAW7Lkk8D6em5r54wUE4J1cp1r+dSyhcoKhjsgNMQPJ6WNiIed+v
X-Gm-Gg: AZFdTZcFsvkcjdLj192UZcp30MRDfhBIubKgSCvnY02nkTGN9AFNHhDpLXQr16Quzzu
	Bf6ggf384sJWuYr980vtMIDDsMKO+zjxA2QSHDLNs2YZm8jovvHZtMknSjzzYj0HilkyHGZUgt2
	akQ7GGveQFcGAKGwJVyAG7zYFQy8NuXJyFPySHKXpQ7Qnvpd2NRg3dPHplcJ751fucXbRl9cxWi
	O8SozvwRXIQH0ntQtlAyFok51QC2nz3BMSd5J8xT5jc07I8cYSiHXeS+Sqpbs9cSPB4QNxV80Ih
	wKs7bmvG3Ec747Ey+jJICZ68ex3s1Xmc4XcgMERiGXRjBW3p2TpT19Rh/HlEHS2sUYtIvyDWOzB
	Ce/GmM7FoZ2EguS72iGw6F2Kf7gofc2N4n9y/bg5/XKTPRcJEUSf513fGYzi4W8AsqY18Qcavht
	Q5OUZVLVTOp+jVA+tV
X-Received: by 2002:a17:902:e541:b0:2f7:5ca1:d78d with SMTP id d9443c01a7336-2f75ca1d9b6mr11310535ad.64.1797866457215;
        Mon, 21 Dec 2026 07:20:57 -0800 (PST)
X-Received: by 2002:a17:902:e541:b0:2f7:5ca1:d78d with SMTP id d9443c01a7336-2f75ca1d9b6mr11310145ad.64.1797866456615;
        Mon, 21 Dec 2026 07:20:56 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7323c9782sm22230175ad.57.2026.12.21.07.20.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:20:56 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Subject: [PATCH v6 0/3] Add TPM support via Qualcomm TEE TPM TA
Date: Mon, 21 Dec 2026 20:50:34 +0530
Message-Id: <20261221-tpm_qcom_driver-v6-0-56e85a9ce48c@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAMVDKWsC/3XQS2rDMBAG4KsEr+ug98Or3KOUIEujVKWObUk2L
 SF3r+yUpuBkIxg0+v4ZXaoEMUCqmt2lijCHFPpzKcTLrrLv5nyCOrhSVwQRgRTFdR6642j77uh
 imCHWjmArCQJJW1KVV0MEH75W8fXtVqep/QCbF+a3I8I4lah8a7snNbs1hyFVrxlTsRJYMwzHL
 pyiybBmZ4AaUyW0YxwQZs0sFrg1Cepy3YXc7IyzxknPQFBKrPfUCSex4J5hrpjS2nOtOGXVMuR
 7SLmP3+svzHid6enCM65RLTwW3ghNmDeHPqX9OJnPJXpfjpWcyZ3RSG4ZUhiJjWix5MQZ9YShf
 wxGmG8ZWhjCpFXAEeEIDmMODxj2n9Fbhi1LKaVbrRBrjXwyDb8zmKAtwwtDnaYEGwsYPWKu1+s
 PguEJ5HYCAAA=
X-Change-ID: 20260831-tpm_qcom_driver-d21c720e73b2
To: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
        Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>,
        Peter Huewe <peterhuewe@gmx.de>, Jarkko Sakkinen <jarkko@kernel.org>,
        Jason Gunthorpe <jgg@ziepe.ca>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org,
        linux-kernel@vger.kernel.org, linux-integrity@vger.kernel.org,
        Sumit Garg <sumit.garg@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: KyIN25k7kEz3aIYEgzhFh7HfJ9gUhbv5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzNyBTYWx0ZWRfX3r6utk19+RYy
 HG63203vgI8o4E7aKIhEkcliHRF6HnMPXMkop+nQSeoXVaLQ45MB/UXVlxJMC6aEUBYnrdNnmvd
 M9d2DMH1DugZ39NTwaWdiQOvnnIidGw=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b2943da cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=bC-a23v3AAAA:8 a=9jRdOu3wAAAA:8
 a=b45o4kL6AAAA:8 a=06eRtniramezx-Kds98A:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22 a=FO4_E8m0qiDe52t0p3_H:22 a=ZE6KLimJVUuLrTuGpvhn:22
 a=dhdsR-PFWuPJUldTnwXm:22
X-Proofpoint-ORIG-GUID: KyIN25k7kEz3aIYEgzhFh7HfJ9gUhbv5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzNyBTYWx0ZWRfX/MnFuSCpq4Rc
 6jWmPZ9GUKuGdgTNCQeIa2weZRFDVtXOGMH5oESxlyXlVNe975RGslHvBxfTfQmo8xmj+j95+Jk
 vXP81Q1yer2OQ0x/JtAKpJEj8XMmwzOdDTP4tOOz1KoayjboCn4zioZrxdKKZkjhswPCjJTQiUL
 L+p3f0BdNZ81nSnLakovOb3tg315N10BuRs9osaQzwQCdR6awZ7abhVpbVRcEuvNKoOXNYHIjNZ
 ELaQoyVd6v7iP3aK0Wl4uSDmlQ0jbdpBKSuBoiQe4S2wNWAca86TE79RJFsP8/hASmyrbpNrmUu
 6zG6Nod4o4esMH0qyo9wB1UvXYHpLwgc/Surel8sZkeFd6FqjRSGOQZW7Zi0agrr0ZzoKhPJEQm
 YHzythIkQuNjNvozguDhJ9hzlfxxozv2cyjVC181CFRPz1ed0tixvwRDs0ezY5o9g94K1lEvqzH
 wlSSyazEFdHmZ6Pyaqw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210037

Qualcomm platforms with a discrete TPM (dTPM) talked to it directly over
a non-secure SPI channel from the kernel. Arm's Base Boot Security
Requirements (BBSR) v1.4 require that access to go through TrustZone
instead, so on affected Qualcomm platforms the TPM 2.0 instance is now
fronted by a Trusted Application (TA) running inside Qualcomm's Trusted
Execution Environment (QTEE), which talks to the dTPM (or implements an
fTPM) on the kernel's behalf.

This series adds a kernel driver for that TA, built on the QCOMTEE
object-IPC transport (drivers/tee/qcomtee/) already used to reach other
QTEE services.

This patch series functionally depends on below(first 5 changes specially)
for qtee service discovery.
- https://lore.kernel.org/lkml/20261105-qcom_uefisecapp_migrate_qcomtee-v6-0-c7d68ce05c51@oss.qualcomm.com/

Tested on Glymur-crd target with tpm2-tools utility.

Validations:
- Get capabilities
- Random number generator
- RSA key creation, encryption and decryption.

Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
Changes in v6:
- Rebase on next-20261218.
- Drop bounce buffer usage in tpm_qcom_send_command(Sumit)
- Drop error return on cmd_ready and go_idle.
- Link to v5: https://patch.msgid.link/20261120-tpm_qcom_driver-v5-0-3d9321ace107@oss.qualcomm.com

Changes in v5:
- Rebase on next-20261119.
- Fix qcom_send_command resp_len computation(Amir)
- Use dev_err_probe in _probe and return appropriate failures.
- Propagate dtpm transfer/end error to callers.
- Fix drv_data after tpmm_chip_alloc call.
- Link to v4: https://patch.msgid.link/20261019-tpm_qcom_driver-v4-0-6889b9804ba7@oss.qualcomm.com

Changes in v4:
- Add new line before goto label(Jarkko).
- Link to v3: https://patch.msgid.link/20261015-tpm_qcom_driver-v3-0-247c8e50250e@qti.qualcomm.com

Changes in v3:
- Merge tpm_qcom.h into tpm_qcom.c(Amir comments)
- Update return values of functions and drop certain error prints.
- Define locality_arg as default value.
- Add Jarkko's tag on all but drop from 2/3 as significant changes done.
- Link to v2: https://patch.msgid.link/20260907-tpm_qcom_driver-v2-0-71a6b1752da8@oss.qualcomm.com

Changes in v2:
- Use QCOMTEE_TPM_UID as 81 for service discovery in patch 1.
- Use FIELD_GET, zero initialised array and log improvement (Konrad)
- Improve commit title and other fixes (Jarkko)
- Split MAINTAINERS entry as separate patch.
- Link to v1: https://patch.msgid.link/20260831-tpm_qcom_driver-v1-0-6f16fa6924fa@oss.qualcomm.com

To: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>
To: Jens Wiklander <jenswi@kernel.org>
To: Sumit Garg <sumit.garg@kernel.org>
To: Peter Huewe <peterhuewe@gmx.de>
To: Jarkko Sakkinen <jarkko@kernel.org>
To: Jason Gunthorpe <jgg@ziepe.ca>
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org
Cc: op-tee@lists.trustedfirmware.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-integrity@vger.kernel.org

---
Kuldeep Singh (3):
      tee: qcomtee: Register qcom.tz.tpm service for discovery
      tpm: Introduce Qualcomm TPM driver
      MAINTAINERS: Add Qualcomm TPM driver entry

 MAINTAINERS                       |   6 +
 drivers/char/tpm/Kconfig          |   9 +
 drivers/char/tpm/Makefile         |   1 +
 drivers/char/tpm/tpm_qcom.c       | 402 ++++++++++++++++++++++++++++++++++++++
 drivers/tee/qcomtee/call.c        |   4 +-
 drivers/tee/qcomtee/qcomtee_msg.h |   2 +
 6 files changed, 423 insertions(+), 1 deletion(-)
---
base-commit: adcad7f4e6332cff3d6d7165f41584899f598534
change-id: 20260831-tpm_qcom_driver-d21c720e73b2
prerequisite-change-id: 20260408-qcom_uefisecapp_migrate_qcomtee-13869d45e014:v6
prerequisite-patch-id: faf4520d818abf0d7533f71d9c8b9a8aade34626
prerequisite-patch-id: b487dfe2fbc076f4815dc6c73b9e68b0b78c961f
prerequisite-patch-id: 9f2c4ee37ba173bdc860f253d44974379f2cf125
prerequisite-patch-id: e86905ac6289821db30fd9a17f73e276e0a88363
prerequisite-patch-id: 09a86ee4de34e0c9cd2e4664c54a6473d7998299
prerequisite-patch-id: a940a0624f1e130d1fe5213952965aa469bf9547
prerequisite-patch-id: 7be993abea2ca36057d9352381a5890f50996dda

Best regards,
--  
Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>

