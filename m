Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812283;
	b=1JBYWl/FO6bSC675+JXhXPX1Ms2K2iVBH8cVX0mi6bzodzFzrVFvtnHcyjgT1MHqU5oR
	 qkuiAupgzzcI45pniobhnqUaUpXLhmAV45wDqH6gV5JzSyKq1ueltQZhM+6ng9gMTpcTj
	 RnPdFmwECPNIHDzamFJLncY93Om4lXqJNYdT9ddsjLBhA3e0OsHEV6rNZ9mA/JXpmtPE6
	 j1Y6RlAdEb4QayexW3XdluN1TjSibAjupphovvQlf1ykz47dCOmqIjgNxb7nULWjWo0nQ
	 /SIhlOlEnhu+xN+73DDQaypws5p/dw+YTGDRUaSdbUVrkVcOfMF6AuzjPhx2LFEAAHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812283;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=g8de4ZW1rV3FcprwMhBMrniNSI5suM/fFnWal+z7wzA=;
	b=eIw3JmeRmHzY3knPmzUBvqBmDRX0Kg1LXoT8OCN/UkKori6KeZtGN78EvNc7AP61wAOA
	 6vsdBQoi+xU1486D0aembVbZD4eYrtadPWXmDOvaN0liLXf28EiH8rmeA5EMO/PlXF2zw
	 JxjnrkEWmeNf3vT2N8ksQEQeICm6kjXZ3trKIWPYsaZ+vBsod8ady7P3j/fg++1mFKQbl
	 oh73hLeS++Zm5U7Csoh8a09ZT2t7jsVmhS+soNAUQactm0ToteKwSqDk+ASM1AoltQOuW
	 +GBE/JtS6RLihe6E4mNFAwSMUy03zzD7mGktd45dkCxpYGb/iLsOS4VrjpewQE9oMyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HpTGBr0O;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kdO8ozIu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25CBD606A682
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 10:31:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25CBD606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HpTGBr0O;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kdO8ozIu
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASM6T1498673
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 10:31:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=g8de4ZW1rV3FcprwMhBMrn
	iNSI5suM/fFnWal+z7wzA=; b=HpTGBr0O/+yeMiGKNIdKiDCKV0Ra+GW0ghha44
	hzAlJS/wjUZtv+q8hjZkTijBYox8QVzog8scgODu8qz6gMPATegCzCIeoRTn8PZ2
	IB/CdQGT4mWjHcJdfGjBta/lwC5avLlorLY44j/V17W1eF1CW5V1UjDzi7h5ahCJ
	E9VKy525Iu44L+vYuwINj2G4N6OEnU9wbwajz1/Rr0ujxEavz0/kmnt/XEPJ7mjA
	HAwKdzag0AWE/VCDArx5SeLXVwdPtScR1OoCyCkNMQiOFh0r6F6DyK8mHWILRpTe
	xCijSfbOMJfd8gAvZ31435A1z8PDxRqLDB6cvejd32NGoiXg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1b3xq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 10:31:21 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so552661a91.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 02:31:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796812280; x=1797417080; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=g8de4ZW1rV3FcprwMhBMrniNSI5suM/fFnWal+z7wzA=;
        b=kdO8ozIuEK1vrLo7a+M4gElrdZx0XZkYBFz/UkagwrIu4lWyo08chq3F3997EL75+i
         QH4CGgFi0NkG781W4+SjLpPsrwFbQSLl4eY/qlcfuy8IMywWMC4SQSxDtRT2tcuaKoSU
         A3xl5UlKyFxkgfWE+DHND++Qu6dycSjzyLeB5o87qOUjUjoRnusyCpJ7EFcAyeclKBp6
         WmFDDypqv0l0CaSzHiDYmyllX55tk/voB4qe/cLhNtgbBL+EdnydcDrywcrJt7cK0fLo
         uMbTcVQ38MNok17koREv7PgoB3PjqkOOCDA8n58CRu9T/QAsMnFumGmx9z7SiEkhubEB
         KQ+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812280; x=1797417080;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=g8de4ZW1rV3FcprwMhBMrniNSI5suM/fFnWal+z7wzA=;
        b=rB+urcrLK6myZqjGDQMLV97j4dXG6Amn0wxlFdkfT5ADtw6J1zGFzVkDVEdgkyLfvI
         2fK5XuthxTjjggUnXpyA3zoLpkcbGxX7HdfjfRB6f6pdU/JAtSANNS6vYdH+xlgC46F6
         jnV6bNAg+eZiNlnDVVrDdRM7TPFMyh83J/QLaGwamLrpvyphFWlTNzvNsirabZTbcpD1
         fA20oQJ6AMlbgYA9wXOhRnxSu06Jl0trVTTz7FsiMY2TkmtHg/6oFPA9M7C1gGJSnzkz
         sECAUOr1g0XaZxZ8k6xCEX3PJGjPYtqI7WrX+p/5Gh//5VKLVsh/TzX/Bcoil18MavLZ
         NhOQ==
X-Forwarded-Encrypted: i=1; AL+hErGlpqCD3WQhJ5xT8U8TNZr1trv0izHc45lPVXXjrZhH36frEX22KvW3QrmcNn0R8He58nSxaEwhc+kzfmVX@vger.kernel.org
X-Gm-Message-State: AB4q+uFwM11rjEzE4s4ZHmIKZasSA0CMPfRAMLUbfIb6f4NMrXqd+xj4
	6k3PioZ3Sx1QpvpVMjCahcCtD9ZLOPqfSKZgreVYscT7nlmDX8MHD6Dr+LYsBkCYZFtpACcfa6m
	qaJINT/RWdeJU2lbCpEiSRzk3P/0eIJFGjTCW2GbSoYsNSaJd6DEywN3Kuq5+R/T/Ri0F
X-Gm-Gg: AZFdTZfkM5pZMozXV4lo4JeNvjcRrqp05KYo4iGKD6PzLgEaUFTVcPWY0XZHelspxJ5
	b3MPnTlaSngt372mSLVYMjjmyMZE4Cei945yuGd+ErmAvmpAWnITG3artBLoJGpQ1RlNzVI4hvv
	qmnr69cCjcNhVdZBoTeg5SGL+UDB557fDzn9PkaQ/2QPnTa8i8ZuDvdffKiW4OiyA0KRe0HJEr1
	xk7FesYB5EXFj4WV0Tyb3GxNS8tjbfVY40D166qO4cNekng4oY1D4bbeCFj86vRxZrA9QCZHFsM
	Rr8GICBmUipZmYcnTyKsHyhAPoH/VsuW3QEXx+bgL4mzo3YOdgNsXSMdWoT0mTfzcf/ZPGoiv52
	IEI8NDv+J1U3UGV385bNnfLtV91jaCN1uJxUENOtG06VU+hG66gPATtTRSkwvfFQnhsT4lV4GdX
	Raq1U00YFEbw==
X-Received: by 2002:a17:90b:1d04:b0:3b0:d070:3c46 with SMTP id 98e67ed59e1d1-3b86f59700emr2322187a91.12.1796812279751;
        Wed, 09 Dec 2026 02:31:19 -0800 (PST)
X-Received: by 2002:a17:90b:1d04:b0:3b0:d070:3c46 with SMTP id 98e67ed59e1d1-3b86f59700emr2322172a91.12.1796812279267;
        Wed, 09 Dec 2026 02:31:19 -0800 (PST)
Received: from hu-vdadhani-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb1d37dfsm1438719b3a.19.2026.12.09.02.31.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:31:18 -0800 (PST)
From: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
Subject: [PATCH v2 0/2] qcom: Silence expected GENI firmware load messages
Date: Wed, 09 Dec 2026 16:01:10 +0530
Message-Id: <20261209-silence-firmware-load-warnings-during-probe-v2-0-191c705985e5@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAO4tGWsC/5WOQQ6CMBBFr2K6dkjbVKKuvIdhAe0gY6DFDqCGc
 HcLnMDNzLzkZ96fBWMkZHE9zCLiREzBJ9DHg7BN6R8I5BILLXWulDbA1KK3CDXF7l1GhDaUDtL
 lyT8Y3BjThj6GCkHLk8ovF2OdrET62Ees6bPZ7sXOPFZPtMOqWBMN8RDid6szqTW3m7VUf5knB
 QpMlbtaG3muDd4Cc/Yay9aGrsvSEMWyLD+1eM4D/wAAAA==
X-Change-ID: 20261124-silence-firmware-load-warnings-during-probe-20516994cd0b
To: Mark Brown <broonie@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: mukesh.savaliya@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        linux-spi@vger.kernel.org,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        stable@vger.kernel.org
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796812276; l=1446;
 i=viken.dadhaniya@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=sNfe3LWr+hOWSseRwWUgg4Yzt7hHI9EuQsFDdvGDsjM=;
 b=yR5ofTxwbi7TSxiriPCB7mac+nJaJyW0xaJTnLImHdOLsXSBmpZX0XCr4AcSWxfcRhL3qjjAk
 f8GrERX1D5/D4orOFEMltqC75CQREQkx8PVW5R1Cg6mOm1GYba2PBwe
X-Developer-Key: i=viken.dadhaniya@oss.qualcomm.com; a=ed25519;
 pk=C39f+LOIGhh/02LQpT46TsUSXRvBn9qXC8Xb26KJ44Y=
X-Proofpoint-ORIG-GUID: 8TutEiU7vGAqEkrpl5Ht4Lx6KVXj0uEq
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b192df9 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=ILhUbDlmDgnjGUV-vWUA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzOCBTYWx0ZWRfX+IgaM2b4sFFN
 B2njzSIQHga7bK073dPmpX/b8K6wfg1TaEGiu1RkFWsQw/uCmvew0pJHnZByBS/Q0kGPTXRGm/c
 J3Kg93m4Ey4GAq81lwczvUhSNFQ3r4+cctFxBbVD9mYtoAbjALgZchtisS36V8U1bro3eQlcA/6
 CXMQDE+1NcWn06vfdONwsEG3p0p0zETCbLPsszWyQGQK1RYMG7w4noixYVnqD0cX96CMlF/Il+4
 Y6YQbjTY/X9pQD+/+kJmK7rBKrATyQqs8AvcXQBhrwWRKb8PIBhuMZSzguGGKh+rGmqAYjD4vF9
 t97/BW6nE/ZiIqZJ73lm57msLPc66BY+qud3coIPOpRzWX5kmk6aUh0XB9cXH2E1GevZL6DqDqq
 QR0OM6iHd6mU3sGGxPVkK1m1rtVhyHJJE48pcViIo/8IBJ9vIr2+3aU+3zu/2sTVcDR84TGm5me
 sEOWuk1prDKLKaR5tHw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzOCBTYWx0ZWRfXxoKY6TlbqZtn
 8XQq0ZIm6NkCPnaJ8ndwtw3nU/pR81w1hMT4SFwAz9qJmMJFeGiLhEuPIcv91W19Q8pJIG00rpE
 IPIqXnAnNdbBBuDzKZLrCY8lkDJieJA=
X-Proofpoint-GUID: 8TutEiU7vGAqEkrpl5Ht4Lx6KVXj0uEq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090038

GENI firmware loading is shared by I2C, SPI, and UART drivers. I2C and
SPI request firmware during probe, while UART can request it during port
startup.

Use dev_err_probe() in the SPI probe path to retain a deferred-probe
reason without repeated normal-level messages. Then use
firmware_request_nowarn() in the shared helper and return -EPROBE_DEFER
directly for absent firmware. This avoids deferred-probe bookkeeping from
the UART startup path, where it is not a real probe.

Signed-off-by: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
---
Changes in v2:
- Add SPI probe-level deferred-probe diagnostics with dev_err_probe().
- Return -EPROBE_DEFER directly from the shared GENI helper, avoiding
  deferred-probe bookkeeping when UART requests firmware at port startup.
- Link to v1: https://patch.msgid.link/20261201-silence-firmware-load-warnings-during-probe-v1-1-4b6df2408f4e@oss.qualcomm.com

---
Viken Dadhaniya (2):
      spi: geni-qcom: Use dev_err_probe() for firmware load failures
      soc: qcom: geni-se: Silence firmware load warnings during probe

 drivers/soc/qcom/qcom-geni-se.c | 2 +-
 drivers/spi/spi-geni-qcom.c     | 7 +++----
 2 files changed, 4 insertions(+), 5 deletions(-)
---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20261124-silence-firmware-load-warnings-during-probe-20516994cd0b

Best regards,
--  
Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>

