Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796293349;
	b=ntCIIe/5uvSVTQ2fsH5sTSnhXNEviyymcHksRZFfan1YjWepL5deu4Kyjpem1bYay3nj
	 qe+jPS5OjKSTECdoMuKOp3174kiy7+KF3wd0SFp4tuNxEzcFgTwBeJawyFau56EqqORzz
	 3x5pru/s01uSLIfET6fS2uTHpfbNxTrnwflruEYrh6pfKiMDsL95VUBnZCgyTv8U4cFNn
	 Bg4ZOxaa3+JB3MzhXq3JAehG2ZajTmN+io6QMjNw2UDmvb0EVftOwpwjae+dKK2TyfpSb
	 nniKb919/QXhQKVScBuxIipXRVUaWKhvthLkrXP08eYI4TQPF16peXYu8DWUZ5WwTLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293349;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=oHRXqiAKjRR0Z8aUzQclPNsBo9fMpUiduRC1RDyJLxE=;
	b=Ip8qq8u8jwnrhEJ6YdyfYyP+OFvTOBXXMT8vBzY6yiAhiSgxFqljq06QkAPvKJJXBBuc
	 AiO5wOOzw256sEHxU3FZp2QNfrcmBR2dWFEwSrfvLCUBgFtaST4ycrWX4B80zLgYZQjH0
	 KLV7rCI4D+HhxCiCKWn3eKULkuQck8zI7LqqCVwmh3E2KXN0MyaffsjL7zyv0c75Kok7P
	 sKzPx7mFuxzS/9+dRuwN2mSLP69n5016HRx3w65dH9Ew2ZNkW3Q5cKweK6HuJqN9cdxjZ
	 2KidkNKWn70LwodnXbEEw29mCKKhXsPc25CLxgIhNN3X61cvPeZFXj9czzbEedzIXwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U82n5D7n;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cl2gXvJu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A912A606A32C
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 10:22:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A912A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U82n5D7n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cl2gXvJu
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGAPG1683692
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 10:22:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=oHRXqiAKjRR0Z8aUzQclPN
	sBo9fMpUiduRC1RDyJLxE=; b=U82n5D7nAzGKlsEkftpxV7uUuQbym6Qjb5Go/+
	iM6cUbss3DRz+N6fdTQRGrJuUbVo9NczLqh8ap69mWf+TqPY1EYXYXCheMHiXYng
	mO71Tx9jIrLRXZ9drhGQninUFwoCF2c5pSIOGnsRx/oNbeUp2HaW+3ffgtPKjqpJ
	1Lw+GBLElKcHvKff4CGxIiECK632ZI5pTnjNP9haJ20b7yDQElqf6xzdqQl4TPpp
	MnnILg4eY8HI3U0uJVvQ5hJxSpofDSibA6pciRqBzCxH6C8cS7joULq6OEkoibVF
	fi8kJheLy1ie1dVyQRQiJ5Q3ahP15whi2wlqdqjUNSLccdZg==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb6dur20b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 10:22:27 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce0e347ac3fso4513747a12.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 02:22:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796293347; x=1796898147; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oHRXqiAKjRR0Z8aUzQclPNsBo9fMpUiduRC1RDyJLxE=;
        b=Cl2gXvJuT7owt7GrDVyKH3qfEz0EOAFz3pTzExE8abNZ4MrhNiFQ5UftDDlZN2Clmf
         VACPCZ93oC2SXQgsf7q3/yxvatUi1VVYLzV6uUYxIInR+ANoa4V34Rrzqpjofcd+Cpef
         Q3qI0Hgmhs6sjFG1Al221sY+VQZ9WfmxkJRzwhUWgeC+05ItNF9X0BoNMXn4wwheko2z
         fWyxz6TRYghBTh70AKWeVBx9flZTdPy7EbsGmlEG8d6fr+ReFK3Bb2EEJXm/qs2uZNBV
         c8ozYfO4deDpTs4NDKFF6OC1+UmQJNEd37mFHMWJSh/qW7Oisp9R+yFS8YnCDFynw2ll
         5pYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293347; x=1796898147;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oHRXqiAKjRR0Z8aUzQclPNsBo9fMpUiduRC1RDyJLxE=;
        b=xmD8s0HOIV3tcPn9iukLLRrfPycn1Bld4jcZRYC5u38hH3JPE7AWI6bX5Erzu3fjsV
         YWE+EiQOlH7sPwkQFr82RVRIru2auWBuknWUWeB/tqrN/tRpARGEeAMeaO+sqvyN8up/
         zQbLFbAeWaetHaYROzsbAZ4dtNWDSDmnmkakL3TMLYQkrArdyme9sqJN2Bd9t0zHXtqv
         XMGjIGwknBAIPz4B/Lq7sast42IEamoClH+bU2WmPlnm/rz2Qu5J+zlFJOkqsSnfE3lI
         na5l7Hmz59Le9LjsyySciVAIL2St7oFJN+JYeymz4Gn2W2U9zCgggIxkN8TAHuEErnaJ
         AJEQ==
X-Forwarded-Encrypted: i=1; AL+hErGrWLJm3qiJaEXZJY5BHYGJUX7BbEtdLvByuD73wAutE7elzSJV8zy+eYmmbtNqBO33YR6IXEwXwoc2IuSu@vger.kernel.org
X-Gm-Message-State: APuU4Z82UDe64E6z1c48x+pQQozZ7YfyUGTlNhA+F29YqoPlK6N8H8Z1
	I4Dqpx6bXlVmAy/N2OJSBSdN1z61nnvKQNsqKuNbTgRV5CqFIrcZqurhNDKXrDzZDYttiRUBjat
	LKEl+kbvZnjj+m6z9637PX3Vh6jq76GJN+5qGsIGBdvaEtAhGx4kw4huvHEAZdw4HsjZl
X-Gm-Gg: AZFdTZdyaQXzr46JMmbhEQ5COMUjgnakVwZhRDsBSZIPVuaFoVUIdpVjBeMA/EqZjLU
	dVMUCM908KJTpQeVyIL1d8UVmBmWnEpFM1iL8mpkVLn+v1YYgHZuEJbU/lv45htldEyGn5w3iDU
	d/UzgkwbXX/yQbLfsUzo0mOCWlPz4uFVWv00qH087F6ysL9pSNNHIGXbXx7DikQvPJ8BWFIckJ/
	u3hNzTF1wrOwsfvcX+zYx4DxsW4a0DkP5HCk+RKutPrcXsi3HCNj6TS5v3FZq2FvfMFHw1T6D2G
	IVwjPbnBH8ZDaCFwQ3uhqA+8CEPe6VurbJTF6noTOZJU+NfopicBZxrzyhiwWWqxQE8awWqq9sI
	PswktjvRI0Rml+4883mHQla0zBgKDD+brslQhIkEr4OqZdZigmAo8qvc+bOhLIBM/LuwEpnzPvo
	u2f4I9
X-Received: by 2002:a17:902:ef49:b0:2ea:192a:13b8 with SMTP id d9443c01a7336-2f03f1cfb70mr430252615ad.20.1796293346563;
        Thu, 03 Dec 2026 02:22:26 -0800 (PST)
X-Received: by 2002:a17:902:ef49:b0:2ea:192a:13b8 with SMTP id d9443c01a7336-2f03f1cfb70mr430252385ad.20.1796293346146;
        Thu, 03 Dec 2026 02:22:26 -0800 (PST)
Received: from hu-gouravk-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f17040cc30sm37274135ad.16.2026.12.03.02.22.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:22:25 -0800 (PST)
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Subject: [PATCH 0/4] media: iris: Fix core init failure recovery and
 iris_open error handling
Date: Thu, 03 Dec 2026 15:52:04 +0530
Message-Id: <20261203-iris-core-open-error-fixes-v1-0-c932ddcee73a@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAMxCEWsC/yXMwQqDQAyE4VeRnBtwIwj1VaSH7Tq26WFXkrYI4
 ru7tsePYf6NHKZwGpqNDF91LbkiXBpKz5gfYJ2qSVrpQ+haVlPnVAxcFmSGWTGedYXz3KdOpqv
 EKEI1sBh+Q/2Pt7/9c38hvc8i7fsBqQBsNn4AAAA=
X-Change-ID: 20261130-iris-core-open-error-fixes-f6c32d92aa22
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796293340; l=1425;
 i=gourav.kumar@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=cZX/VQyFV6uQhLeO+Fr3ErwtWKZaR59LlrscI6+r6NA=;
 b=SGBSVCN60CLOXQbAqI3PXObXx0EaAzg3eFrx14GfXKD8o4ONSjpv1DBL7LPvBHot0+Ma2dzAP
 FUkqBivCEjrCoalLa2+X/o31YaEUo/WYv+07L7+iC00h13Ep3OHUDo7
X-Developer-Key: i=gourav.kumar@oss.qualcomm.com; a=ed25519;
 pk=pp/OfJjGYucjyEYKqArAaVDesbfWZ44Dom+QtAdDZ8E=
X-Proofpoint-GUID: 92QWEWvprDh8ZpEiDPyQ670J2LCnsTz_
X-Proofpoint-ORIG-GUID: 92QWEWvprDh8ZpEiDPyQ670J2LCnsTz_
X-Authority-Analysis: v=2.4 cv=ZsJ4uN7G c=1 sm=1 tr=0 ts=6b1142e3 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=VtsdGAVJt_niEtcScVAA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MSBTYWx0ZWRfX8i4f0CzyiMeB
 6UjZu8s+jQvGna447SJq+uT1tULy1dXhkWa0kSCsuPIAkfeb5HcP3IVGnO8hbinOXx2PkWzRh8o
 fJNMdtFQ4dvMD9XSyBLqQ+KCWVNaCOQ0ABiwtCLhiTxuNBXsdroVBT82ybxxcm+8wfTbqv01G8C
 S9cJ+k6O1o6y7ueAKKrzsOOOGyamKd99Wi+mcL/sO0qKSRzMgs4SKVvu9HmCbhLNUA0sPtRt5yd
 4eZB6AZ/90trWh5+/9Zhi0AUkdYekTsfDax8YwZobkRH/sMEs1+rIGS5R7SJeEXJ/g2m9yZ69Xn
 yyt4cNk9hTDPto7TwN0rcUfydAHQ1TO4VmBj+xuMJyv/QLK1LW4q46WpO4ZsaCnpXw79XcvFbMX
 zvm/S2ZTKWAvgi+fL3kMgQMPO5m9RGXWB++L1FIEb1pEv8XKAPfwJopkzluqbKcaahFW0gwWuwI
 Qm8IEUMGkcgB8z6ji2Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MSBTYWx0ZWRfX0VcauI9KIIi+
 o4g1YflL7GG5DfojoHnAGCzdS7FvhCg273khPNo2dRLwJuum2PcesYmxQMQtswk5YYMOlrt2qoe
 ywxE0Tm4m0gJI/gGqUG9a6WysqeadPI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 spamscore=0 adultscore=0 malwarescore=0 bulkscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030041

This series fixes a few issues in the iris driver when the core is
brought up and an instance is created in open.

 1. Tear the core down when the firmware does not become ready in time,
    so the next open starts from a clean state.
 2. Fix a NULL dereference and memory leaks on the iris_open error
    paths.
 3. Return the real error when the m2m setup in iris_open fails.
 4. Drop duplicate defines.

Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
---
Gourav Kumar (4):
      media: iris: Tear the core down when the firmware does not become ready
      media: iris: Fix NULL dereference and leaks in the iris_open error handling
      media: iris: Return the real error when the m2m setup in iris_open fails
      media: iris: Drop duplicate defines

 drivers/media/platform/qcom/iris/iris_buffer.c     |  3 ---
 drivers/media/platform/qcom/iris/iris_core.c       |  6 +++++-
 drivers/media/platform/qcom/iris/iris_vdec.c       |  2 ++
 drivers/media/platform/qcom/iris/iris_venc.c       |  5 +----
 drivers/media/platform/qcom/iris/iris_vidc.c       | 17 +++++++++--------
 drivers/media/platform/qcom/iris/iris_vpu_buffer.h |  6 ------
 6 files changed, 17 insertions(+), 22 deletions(-)
---
base-commit: 799dd936553182df5770dde7f38d94c8337df75a
change-id: 20261130-iris-core-open-error-fixes-f6c32d92aa22

Best regards,
--  
Gourav Kumar <gourav.kumar@oss.qualcomm.com>

