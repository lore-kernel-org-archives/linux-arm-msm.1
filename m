Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206132;
	b=QD3SYr+czSPWtC+Co0CSqa5QqpnLf3M8exX6ahFh0Ao9V8i72MuV983js0+Kxrfs8jbM
	 OpjD22bfHVLn3PZrD7gDy2UwNg+lGQav4mpOX684GyADpDdR78fxn5zkgoFcINJ2m9gTQ
	 mfxttnSFMjpFGb+IG2mcMYAsiSx+0GgXLFq4UY79O88U2WoPw4jsnnQhA7OHcH/2SSu6s
	 ew1vKwYY9czGDLtjvrGMAH0ef8YUXz5KBjjhmiTIMM6IkfjMdnlkcrCMGLszde+QgUE8R
	 Q32eacyL6B/bgEt4llFJ9xKwneR1x3j5fprCNuh6NbcSUvr48g3aq3xjIBDjoZVX8Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206132;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Rtr4PetyPZdTICybIRUuuk4TUTg8n0ZT8awwhRXIEMs=;
	b=4YhXEqWfArdkQ6vJUO7ffVqPsaPblbMpmvUACDNXoJzY3CM1L557IoPag3vb6yNwDfdp
	 xb6OlL1+NFCVB2D7+Z+HegMw3exZAvKINGHWxf7EgkBb3nmcWI2TtL8JrR/yIBPzIFtNC
	 /CqrmTOfI4dniEirYfgHoQngzYaOhIoLbqlFwrwzuYn8c5fTQnk4h6lqek+9ndCFWFicw
	 ACe06t7Bw4hqPMicjOfcYCggyends0+ZABjg14Rt9vBLbGIqZQoHzUdGHO7tPWzHG93uR
	 Syb21GBzNARSvKDhusjlNm+UJi+o8LPF7uIYHgJSJMMALkeJh1KGHzWkXq//yI27flA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nuQo2F66;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dmktlwni;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 535AD606A6B2
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 10:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 535AD606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nuQo2F66;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dmktlwni
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pRJk4111147
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 10:08:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=Rtr4PetyPZdTICybIRUuuk4TUTg8n0ZT8aw
	whRXIEMs=; b=nuQo2F66u9Z/yQuU82P6DqIRJzWSDNUMqk2zzgChIp/scpzI704
	b1e+oWvrn23VcpQnqwYEgDk3a16LShUSy70HQZNJKm/poF4IJHEWBg4qK0u18XOB
	w5PnstJmBpisYaE3yOUaXV/peeRgeN9YR32c1Mb8bYWaZdxBQ+oxgjpktw7Out1s
	Egx03jrwXRL8doRW7eT0JiOsppqwEhcgySCowcZ9ma8KQ3gk6zr07yigPa1343dZ
	SrHjQB38vFhjv1NKk3nRL2vS42Ox3B5miudQBZe4wgp34YLS1dSFebBmCL6n1/IK
	wtfM+UYYADUxRlRwZJRPB0ktC44YuJAHSEQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja29vkrjr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 10:08:49 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f09a37f41dso98317695ad.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 02:08:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796206129; x=1796810929; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rtr4PetyPZdTICybIRUuuk4TUTg8n0ZT8awwhRXIEMs=;
        b=dmktlwnin0QnDtCVHPvOZnzPQfA0wtXYWF0al3MCcUIBK37h045LfhpIPqdhRJVBkd
         eWdiSFXXvKIrv4B8Ou1fNBGJVT8YCdXAe5Zr/WK2NlHMXwey0mvQ0WKT+/YuyHJ4fqiC
         oJ+OhUapmsk1yHb7fM0SgwBFcI0mxzCFq73wVPpbg/MKt4MScnaubu9EjMAeLwxUfXJh
         vdlMBDk9WcmBFSzSoOaKPf0qylZ+DgKVzyR3Z5NJT4DuQnYUupMKXiszaTuaIXWVBhee
         up8E/3Zc9xb9+xkR5u2GW1vaviGF3iRIlOHa7JK9T8Z78XDjhHBwr14chwh6Kgdm66MP
         UR/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206129; x=1796810929;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rtr4PetyPZdTICybIRUuuk4TUTg8n0ZT8awwhRXIEMs=;
        b=UEg3hPgIB8ct2CKb8oAHKtnmNtrAHBoNuehmVqmrS6hkzAUvQ6CkmmjEVXZdWIYQM2
         XtjSKj+eiFZW2Loh7lb2ag9iupX4iUSikLsxoSOf/FLL+U0m09wbpho6CqO/i8JB8WJM
         iEkv9aOC+pkqUcQLhLK8CZ9owuMfNRLMJNRUNwK3MTxKbFY1fkd3B2+DFuAvnrcpmhJ4
         hVcgyVVPnn+j288BUoLoMgooEeuWypNnv/I17aaxusdmLM3uO0eiYZvnEFRaIeIwxeKi
         LWPiJqt0X3x9fc6nHKy+x/DL8DgrE0JP/ULgM8ZpU/tvK4nhkwgkASEOIc14P5YLiZQ2
         rihA==
X-Forwarded-Encrypted: i=1; AL+hErGdPCRYhWxgUtdbp1ibLaxqjL3pjboxN81kdnBbpH69FRWL6sL3uUHAiHncMvRWAO0NclaGeYj9+kpGWDq6@vger.kernel.org
X-Gm-Message-State: APuU4Z+5oirOg7mq1QLNM2LyD6HNvORZ89SrIROMJcg7JrK4ujjhukMH
	AKggoZQv38KihPHTWs8nN3hqXiUX0KCtZGyjbWYxR6i7NtLvEl9eV86DvMtQaXmvUPHz6xaWmOb
	d4LWjw+hs2R1MbC6q4dEfx492M4X4qc2qVJFcmA+LYxk86nnp1soaJBHPiih8sjivnhJM0jDUvJ
	mJ
X-Gm-Gg: AZFdTZfFglSkZB8EnmfM21UWtgkjcnZ/33TUFM0SHYK7W58Hj9abqJFmBz0tlDc/Asy
	VXHoKcJBScMk8WLepK9UcthDt0WiszHhSxhrlxOOlTpVFr15PJEZrka9czwBCBSiqeQzw6Ga1iL
	f7ZDX5iekm2n02Pw3vWIFU9fc8Hgdxjd1cYpwLFoWxsmiRFpadb3gxVowVs4NSLkB+MuJQzsTMU
	ips53tUcP3Frl71vqRL4XAn8etSmbzIikBfTZnE4rbaANrDba8avANpMmZpcavaH4FiuoscS2sy
	8YZZ7Ga94+HRSDENWMoebbyzo+45fyjyY9/yku3GcWpvEcbcM2dHbRqxdj8p5JRSZyGl5AD31B/
	/62+NNWFCQgW8Y8CSdhuB0O18moO9ztLwGVaq/vzWtkd1AjjzNT/GRJDDT7+QwYiKJF0nQCid02
	9yAg==
X-Received: by 2002:a17:903:2308:b0:2ed:3e3d:f0ea with SMTP id d9443c01a7336-2f03f1cd81amr384323685ad.20.1796206128805;
        Wed, 02 Dec 2026 02:08:48 -0800 (PST)
X-Received: by 2002:a17:903:2308:b0:2ed:3e3d:f0ea with SMTP id d9443c01a7336-2f03f1cd81amr384323425ad.20.1796206128331;
        Wed, 02 Dec 2026 02:08:48 -0800 (PST)
Received: from hu-prashk-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03ee844acsm204391955ad.2.2026.12.02.02.08.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:08:47 -0800 (PST)
From: Prashanth K <prashanth.k@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Kishon Vijay Abraham I <kishon@kernel.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org,
        Prashanth K <prashanth.k@oss.qualcomm.com>
Subject: [PATCH v3 0/2] Add the PM suspend/resume callbacks for qmp phys
Date: Wed,  2 Dec 2026 15:38:13 +0530
Message-Id: <20261202100815.3144017-1-prashanth.k@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfXzw0PC18ayD2S
 9mM9vbA2S4OtAjxQO0avtL3S7ip0gfldzqtcVcOjtstiCY4wnU0HscsWYorCTY2mu4m3fBT/O2B
 qhQgR5s2LMFfJKIa9Xieyd0ecKCPkWfaCyzwfA8ZWBqacxhppvw810Vr3ZgBIRmOFlBe1+BZDXv
 bWtt1dH6dSRW/oTL7R5k6dv9O3grnLC6Ku11pZ5LiF0haK2/aAB3G6kdwe5i46jYaANGJO7w3da
 KY5HkLYkcEiZR7fi5uMX4eVGO+8HRzWwnKr29Ht3nYN62mJOUr3+bKw+1A2/PyvLuCtXErkKMBM
 +DV0FHMtxcPZDEZeFnkTSrQ7618l1h7h3deVjmFuWXi4C9qSvGl9tze3ChsmGHH6Lrjg76oPXUI
 AbligfAXV5dHGwPaxH2ocVXUH2nh0Ze8nERz3AaDp+5Hr/Q8BJJDos9fjT+IS3Z1kg9ER0G2sr5
 ub+UQORPzVh6b3bCVkw==
X-Proofpoint-ORIG-GUID: WWWHzFkybiCzyitD5RLyd-1RcD02edZE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfX314DsOR1Zeuc
 FUgELHSzasYabGzsjYRQyH3SEzpMNs5gsCCvdluIjTrubWqZks6iV9wJOL7GehdmokPrPNBqda8
 xItBPz1sZrApBxwYmSRMVmxILsg3VIM=
X-Proofpoint-GUID: WWWHzFkybiCzyitD5RLyd-1RcD02edZE
X-Authority-Analysis: v=2.4 cv=JvFkP84C c=1 sm=1 tr=0 ts=6b0fee31 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=XTiyaUTlGyA9VQMz9osA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020040

Currently the phy clocks are left ON during system suspend, this leading to
power leakages. Prevent this by disabling the phy clocks during PM suspend.
Achieve this by reusing the RT suspend/resume callbacks for PM operations.

Changes in v3:
 - Use DEFINE_RUNTIME_DEV_PM_OPS macro for the dev_pm_ops.
 - Line to v2: https://lore.kernel.org/all/20261113103111.156476-1-prashanth.k@oss.qualcomm.com/

Changes in v2:
 - Added pm_runtime_force_suspend for pm callbacks.
 - Added mutex to prevent race between typec/mux callbacks with suspend/resume.
 - Link to v1: https://lore.kernel.org/all/20261022104321.306679-1-prashanth.k@oss.qualcomm.com/



Prashanth K (2):
  phy: qcom: qmp-usb: Add PM suspend/resume callbacks
  phy: qcom: qmp-combo: Add PM suspend/resume callbacks

 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 13 ++++++++-----
 drivers/phy/qualcomm/phy-qcom-qmp-usb.c   |  9 ++++-----
 2 files changed, 12 insertions(+), 10 deletions(-)

-- 
2.34.1

