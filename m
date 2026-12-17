Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537000;
	b=o4zTZC+YXtelsEgpjpmq7VsDeXoxIeoixe6gyQd0dUbtSQWacP317FnALT7jw36vS2DS
	 gk0vQCwkoHdGQOXCvveWX70WBKvWMWzXabL8f6hPB0D6fUUrMq83Ohsr79VsLAkbcyUrz
	 ewmBB2nD4IIMqIhEcnMZ2j9Wx0YnQQZAKGXKowVDKOuhxTNkO1QOV+nQ/ZuGQAS83GSTF
	 84rwnWvZrXJEcfoj6EoIMhKuf/NkxG+rBHZ9UtCPGrHFvhjntFn0BxOf0+PaHscnSjjkW
	 n8Rg2nagZ7efoRHZtkQyvSzXh4/XXJSeyWiH7V7iUQmvTxCxlx1+SnCF1uDOTj1oWTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537000;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wwb7caKO3huHEW9n+Of0NnaHQofGBLOn3yurYi4s1ZI=;
	b=UntZG7ajNK18QArUAgw+NA/hryWaXkNJis71cPiUyWiaXFqcJLj0ZXTjG2R/tUmDAm07
	 kzmphfx2dZfsynCuF/drHIEO4Flcq+Zuhcy8vMIicLqpSTH5P/v2k7buuCHY0wKbtzHfE
	 U+laUs66qXP4TQoxeuwXPmBcDixf2Rva1DkF7fzte99vF9bnkzXzQSKZ5WJArZbbUREa9
	 XELIJP6UCyH20pk4KMQ7atnb+jE57O99tuMRvvdK8N5RY5KFdH2V4/wL8K/BbMLsPhBM4
	 f4GrrhyJXyR+cPcikd8dE8ZIhGsKxEaaXOh/cOgHFIZ0fsECLhcLNTVURDcr3RLyVjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CjC4ODUc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JziEkcHo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDB09606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 19:49:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDB09606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CjC4ODUc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JziEkcHo
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJaKNN2445522
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 19:49:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=wwb7caKO3huHEW9n+Of0Nn
	aHQofGBLOn3yurYi4s1ZI=; b=CjC4ODUcVWOSzkV/qrY3zEqNfc8KUdKyvPYJAJ
	CeUk5xkl8R3LDUSD5GuXNiomGhuXMu17BPjPq5PLFlHBO/hYOMhc7rApD9+3znP8
	Vwr2NDBz88vgDAG/J5oaEUo84uLsvDMoY3U1DTofX3vZZIJf3c8yOhLTUxc9YHD+
	69oNOY0Ajkx6R74HwyyWUk6CGdoUm+6fS6KwHv8m59g24HoQbkuHgz8FBJ8Ptro+
	c95/jBN2GvwNntA0XP0HS0/ujYT4YL1Lb2AltJmu6w6b0PcZmRpiCL2bpHx76gJ/
	xM9rpsiH0DHBeqW1nPJA5ILNGqC75QFG8VUkxPeDfvMo9BtQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcvejkv2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 19:49:59 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f2373e9b4so135748185a.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 11:49:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797536998; x=1798141798; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wwb7caKO3huHEW9n+Of0NnaHQofGBLOn3yurYi4s1ZI=;
        b=JziEkcHoEt03E+agTCBf26Eo6Q0olHbgEROpHYzzKYX+IKvLTtjqkBy77k3bVdaL/O
         kBjfQ6xXKoDXi3UQGsxOFLcZOocjdPBBwcE/Qf/DtoPrvfT3veEvsqkzlYZxcxi8BYUn
         3pxUXIyHdXyPEkvsLILp6yvMbfNuNhqEYqGSOsAfO0A0VrDizxc0lNHiZM1wE0FjgRHv
         FuymlVJV/71aINgS/J9c4DlkO0VWN74V023iDq8hmTzC37t+gjR+Nrfh92WR3FZEMr1U
         6cHwi8X5x4Gy+TeSvDGcHfdj2mMp7rtlEIFVqIABSZbkZUs5sWBhzMC2EK3uG9I5bBUc
         uvAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536998; x=1798141798;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wwb7caKO3huHEW9n+Of0NnaHQofGBLOn3yurYi4s1ZI=;
        b=NxEvpGz9WO7iHy1gYjjOJ7LsoC7RZMPjMPkJLrBzAYDiJ4RKfeDHQ5syVSnFknxq26
         IIv+832GjpwAEz8AWBymwf18VRRfV7jFy6JiDIurarTHok502bop0yO9gCIo11L+gvfI
         2pJlvclR/wDmWF4FKQSpsMm8qaWniGpTc0rtfV5JxlQwg+dGz+5CouYKnQA3odlw0LDY
         glU+/py15M5Y9o342dCkUdHrRha5vTyuazC2nbdxXJ1rXPL6KP2ZEFXE7u8yKO9+MCwZ
         Soixg8Ix/HBbWHnbspAqisnBdDtDK3q0xrrs6S3CdlqjUjHwWU7bYhq357im1WVe809g
         ncsA==
X-Forwarded-Encrypted: i=1; AL+hErFM9rODKkgX2ERGxKFIjwe31XYgp0JC8omoFt9wrAtzANzEcaXJJnqFIv5C43Ic1/vTDKjjHHwvHYyULd+h@vger.kernel.org
X-Gm-Message-State: AB4q+uGKlp9T4hAfa9kSp0PfQ4BQUeuXLpSscqrWjTwPLMEHfdh/mx16
	Pfd+f6zuQeir6rMRLc1TDSFiVw/MLCJfrKhI0mtYN/+/VTu+erujfcSR7QBORdiM8g0eKbzBOG4
	vlOsfppAWHVwO7QzjZA1Geb16BCyT0b+3RcHixoXGReA2eqzH0ss6jyRwRGIkwV/HCp6/
X-Gm-Gg: AZFdTZfi5XmFwG4du6W0sgv5BlQ/IQX9OPLBYSR0gJKiTV5UPmmhkltktWWmKPlt0W/
	OwKfvD49hHnCvJei2d5Nc+UM2n+YD7oytfE7Ahc6F1rnrMmgDfwsWbTfu+2Khcw0vK/m1E3Kilo
	JFr366QAEIkZXK3Jxi6BBD9nXH49iI1XYqL1Y3C6vhkE3thTHBWElaw3eRwvcRUvWg3O0LB8i+G
	PWk1UMa6inu3sxxDRZYdr5UPuSo7W1HAAH3AlMdFCbz8pfcRKGTy37xvmsWJPoqRZ8tj6BriDY4
	IIX2XSp2JpV33mCeIUgG7FcVSmN1P/x0zxuzXYL3YE8JRH99dD528lQi3NyLQ7BwZZLgjdR+Pyw
	TOZhhOwgeET3T3lETxtUn5I/lk5AfyQNIi3zFkKzwZzohqVOU3Zw0lSrlcrme0ZPpycx+RVkabH
	5MZ918MDmtysY/ShnAxhCr72JITARyjUU4BDYy5fpZ4kgtKP7tSWNy5vped5S1LVfEEqlFJKsZ
X-Received: by 2002:a05:620a:5396:10b0:94e:1b4c:1d5 with SMTP id af79cd13be357-94f12e8f8f8mr390502885a.78.1797536997792;
        Thu, 17 Dec 2026 11:49:57 -0800 (PST)
X-Received: by 2002:a05:620a:5396:10b0:94e:1b4c:1d5 with SMTP id af79cd13be357-94f12e8f8f8mr390498985a.78.1797536997264;
        Thu, 17 Dec 2026 11:49:57 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c565aad5a4sm292560e87.19.2026.12.17.11.49.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:49:55 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH 0/2] ASoC: qcom: fix PCM streams on MSM8996
Date: Thu, 17 Dec 2026 21:49:51 +0200
Message-Id: <20261217-q6asm-fixes-v1-0-ab9729a54e64@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAN88JGsC/yXMyw5AMBCF4VeRWWvSNgheRSyqHYzErYNIxLsrl
 l9O/nMBoydkKKMLPB7ENE8BKo7A9mbqUJALBi11prRKxZoZHkVLJ7Kw0kgnsciTtoBQLB6/IQR
 V/Zv3ZkC7vRdw3w9Rp0LpbwAAAA==
X-Change-ID: 20261215-q6asm-fixes-c0a0d0e984f9
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1303;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ZwAPSlmc6VeG8jU/k26l9bAgqRYD6cBgov6k3FF3xZU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJDzh38Vch2sU8rAEUePAh4/molkrJo2aKBocO
 IsuulEbPKKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayQ84QAKCRCLPIo+Aiko
 1fd6CACKeCZ6OdMTrp+e7RSYXKPmPqE3Li15vJ/eKbUA07eYwbd1uBCxIFVTMvLQ/uB1jCBkoct
 25m8D7MyNrt0iasbp1aDVyJ0BtX7EMW5X8VPHMoWizuA6b70lVWKCre7z620uhifwLTTYESae67
 b7yrhLCLTDI+oYfxUpspU9JSjXKWlnvuqgEdrAnKJ1Mu75QFGGRuXn3HEFV2kFWNpBxcFpm7RNo
 QDKV3vn57zBxeZND48mhqFB/ILIRNhlFe4sZLa11PzjmSflzaH/wGElqpfQEeMcAUDLMKm6QrD2
 UCMe54mjYi4vo6eGShRpJ/t/aYAjvmXSnMDZKeqsLE/Fht/u
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX6Qd3reGWYNEZ
 DzcQBTa94DLpMkjQixqYeUbrwgr+hnXzFUp+DrCHHoStoP+xhNraFeMvJyPC9qapja17lLx8eD/
 qgnhtKa9odsWWDiV4WcQ09pALSoi9lk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX/nceNtRpfQgq
 0RnfP4hVv7q3Ym6hTrIIeXNLWwvdUxe01feHHTluAtHM3l7ycnuwh00jvawdEurd62xnY3ev91R
 U5RW28cRUhO/Jyo+H0o4qXTMOy9sOAqw1Mn9LA5J+x+ppe0g8vvGCiVZMt0pPBuGeXjyxBcG1Ab
 oyOrxEVrkq5W8UJs4z2ITctZQZcTQFNdvq/DECMwC9LJolEvA7Drhk+NfHSbxQYLBIcI7dtpUcg
 UJjY3KrxeUyGbbeIvSqyiYl56H5YYxbRPH77b+qfPgVzqlZBP28XuvuLYbUyJKeR5ZiaJW+5QPY
 6lJR7oDTi748ERWjrDE+F6uzQnut9A/AsVq5BD3ayQL7aci3RBLJ0qTlVqhSuI7uJk79L1iCDR/
 5ERZ1QcFqd+Nna7zwIIU9rWEZR/GIanZGayHhIMyPRaAPF4XN8HLIOET3UXh7hy56+v6GfNBY0L
 b4J4cdk3SGt2U4ZyP6Q==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b243ce7 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=-Y9ClikNVa_QpjoOmy8A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: VYUT9dyfN_Pdo3XX9b7cgXBjCM4d_1pQ
X-Proofpoint-ORIG-GUID: VYUT9dyfN_Pdo3XX9b7cgXBjCM4d_1pQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170078

Commit f29b683543cc ("ASoC: qcom: q6asm: fix 24-bit PCM level via media
format V4/V5") broke sound on DB820c. The ADSP firmware of MSM8996
supports neither of the new media formats, so no PCM stream can be opened.
Once that is fixed, 24-bit streams still fail, as the machine driver
passes the new packed S24_3LE format on to the backends.

Use the V3 media format with such firmware, and select the backend format
for 24-bit streams in the machine driver.

Tested on DB820c with 16-bit and 24-bit playback over the headphones and
HDMI. RB3, which has newer firmware, keeps working.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Dmitry Baryshkov (2):
      ASoC: qcom: q6asm: fix PCM streams on MSM8996
      ASoC: qcom: apq8096: fix 24-bit streams

 sound/soc/qcom/apq8096.c         | 12 ++++++
 sound/soc/qcom/qdsp6/q6asm-dai.c |  9 +++++
 sound/soc/qcom/qdsp6/q6asm.c     | 87 ++++++++++++++++++++++++++++------------
 sound/soc/qcom/qdsp6/q6asm.h     |  1 +
 sound/soc/qcom/qdsp6/q6core.c    |  2 +
 sound/soc/qcom/qdsp6/q6core.h    |  1 +
 6 files changed, 86 insertions(+), 26 deletions(-)
---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261215-q6asm-fixes-c0a0d0e984f9

Best regards,
--  
With best wishes
Dmitry

