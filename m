Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044244;
	b=nUE0KKCC3xLbBN4bo5S7fHiCSMSnwnxES2VqYkjf8E/mXKXI5wm238II41louJNOs3e8
	 yip+Z21FXjuSk7E2enDLuTG5ohBhO+tVk0DRYdiqYFFQtsY5DFbkQTW9huXFF0vXn0WTJ
	 tO2HUaTp2WzXEqzOWpqUtB67C/HrNZLIbAqG+FJVk42eOI6Kg6UTB2sNLgPfxPpUs1I9T
	 cwUZBuwLcRyKmlb+WS0bI085suFaxl2B/evYwG6CMSFzhSLFiPD5vVXhOlctb7gSGOAq3
	 xE4vBiP9ck7dPvsaUaUlOGO08viPV0iiPonQ6QdqFHoH8nwR2zax9cGXDeq9WauvssQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044244;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WPiCB1m4RQky8Zubey5gMzX7YwkfmRbHJYfEyf5W/SU=;
	b=rxD/+uQMRt2JfoNynPVJLhkmt/VuZn9vJUeahdgmzZkG1EUdXUR1Rd3f9KKSzCST94DC
	 ZiSp71l5tQfP/PlZVeCMJgYYGUWbnwYsSit5sB7x5v4bxEaFWMJOjpKHfoLiA3DKSfXzn
	 kfs3XNbduJhQSEd0RBNvQe9zWQEQzUa9lwf56uI4LGy5sYwdAzehYPqJFzvr8uKyGES6n
	 w8SyXl0SXBaEO+EA4CITC19EUdfpbxC5afUJNUHR6VQ6iUN0TUvv1QDWGCHlA3sA6tdKd
	 WQh8aWzEZiWuiCSnBrruf2MyuNTwPsaUEQFcqaPmQ7D8E4h46PC4WN5pSynaizlya4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JZC4FL3u;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IbeY4hLX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0DEC606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 16:44:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0DEC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JZC4FL3u;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IbeY4hLX
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNFpWZJ2941486
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 16:44:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=WPiCB1m4RQky8Zubey5gMz
	X7YwkfmRbHJYfEyf5W/SU=; b=JZC4FL3uHxUlXHDRJwm+pTyOmmGdu6mt27u38W
	ds9Ezg8oRZy8BAZ1MvJ3DKtcjc1j4geL+cfhf4cD4tspBotXc0XCtW3JDPh1AcTs
	SiPjyJM51tfXgYtXjzw3ntd7LZ/jgYBMrBhjNJLChJtxXiulz/6uxP2ih7CVYhyz
	h56Rmt4nk89Une9eeMHxTyThkmeo0iKNshX+xBoLGpyk59nGPvOLtAkUDG0uzIN2
	vPXmeLJULlsVK6fAPnTzz2566BkMaNbrADocOXRPsrGvh+ukPxG0wwHrIxhw6yjt
	hWb+mxmp3SYiBVjcKzUzeQH+XqTLOY11kzgIdFwlt2Z7OqQg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr0bgbsm3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 16:44:02 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b59530b9beso1929638a91.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 08:44:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798044242; x=1798649042; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WPiCB1m4RQky8Zubey5gMzX7YwkfmRbHJYfEyf5W/SU=;
        b=IbeY4hLXcgzZ2LYZWYvMCedY9UiO7AW7jUJeVb9DFdu3vIJsyXK7CM8OI4z6f7FrAp
         We10Y48RpMhw07cso/qbRpKpee+38PHCYEHLB9FajBpW5SwiHBolNhqkF3l5LGH2xiC+
         ppFvrriwsOCuPxep9HSmRCTTVjlBHaXnpoPNRiQsgCsYyPFNI5hoqFy/kVRvlGwuE5Ry
         VTQgKS8kfsHyTl5ACcOz/1Oclpfqhhb3uHnyAY2LQLLvLf3GLE1+/7i8OuiZSD8zKsai
         ntvkX6MUOtFe27jsdSNfty0YsvadNSS+PDZ8BaPLxzxQMDyn906zB73kGCmdC6iDzvi0
         YF8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798044242; x=1798649042;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=WPiCB1m4RQky8Zubey5gMzX7YwkfmRbHJYfEyf5W/SU=;
        b=ZCe5SYAO/MpQEJOUGulKcQ/pLFQANEqcl6b4f9jO4vTrnjJuZo+jyQ1k7TmQ7ytJCF
         yuxmv3Xss1imZQ+pO1+qokOteAFUWYif9cXfEFapzv+96OsAYiPXHGiUh+wqiT6ON20Q
         EOCws3SM9Bxy3teWWsfsotnwbwth1a+iM1bBeqQbv8nkY0SlG/sEZKEVmfobCsJ/r3Oz
         JtHKXF06ePBkrQN9GF6FoxOcmAPf0HeDm5kkwVTPC9N+00SO0ddTalyUMW4HDLO3enlW
         7tgF4fi7g4pnduarVJpq4xZplZWmNbS1BdOZMn8Gal9YkGWOh60960kQFgA27TvstYcP
         YoDw==
X-Gm-Message-State: AB4q+uGhOqzmJalEYSwkGTk5+p7AOh6+4visr2e5u9vb3GCHEgFcVBRl
	pT6qqQ+FrTb9Ah7ur8dfK5Lb3nj3ahoEe4ORx61D1ix4WbHRoAAMnlhWn4kRJX+Tl1gi2/4/bPT
	rPMq/0rfWKQDLY1oaZ/g1lB6JAzSmp9F0yF2kkWJyWqr9GGrnLCCud1S7qEjM+FP6vMVp
X-Gm-Gg: AZFdTZe/FW37oHxg3pvC0Ziz7SwhnvNyk1bm5z83H8LPXCh37V6lJTvte1fxetUH1S9
	waTfzbxDYtDBsIRt/qKmeq3ktZNf6FfGyweB44jmjAeNyrIQ/uzVQX59pKkVdk25Jf0T0qBFMGw
	v+MZ6MiQegFYKJymCQX8wl6jWIvBuQbfqTVzsMbktZMiYdSY6HxhaEmCJA/Sm/YuVqcPX6f28Pt
	1hNhy4A+5d6OK72W4oJHHCCSivzaJ2NJc2W2d6Xn8krB5nk1Sjwe6x8xmHbqCh+TNBddeWbUCXR
	5DY0ep4TDodQhtGqZiDMjCBrsmpv4w/79dbtc9689VaxYBA7KH3+Qgt9uTNLUaPkxGkggxa1Vq9
	hb7iw+jbFA1xFn49S46O33YF9VCah9lVpj4e6afR5BbwL/6rrgC0Jt2K34NNU6jGX08qlVMrm8z
	in7spQBjlLb9CMroNgkzI=
X-Received: by 2002:a17:90b:1847:b0:3a8:7096:9b48 with SMTP id 98e67ed59e1d1-3bbbaeb5854mr5417478a91.1.1798044241759;
        Wed, 23 Dec 2026 08:44:01 -0800 (PST)
X-Received: by 2002:a17:90b:1847:b0:3a8:7096:9b48 with SMTP id 98e67ed59e1d1-3bbbaeb5854mr5417465a91.1.1798044241238;
        Wed, 23 Dec 2026 08:44:01 -0800 (PST)
Received: from hu-nmalempa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm10701248a91.4.2026.12.23.08.43.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 08:44:00 -0800 (PST)
From: Navya Malempati <navya.malempati@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 22:13:55 +0530
Subject: [PATCH v2] soc: qcom: qcom_stats: Add support to read adsp1 and
 adsp2 stats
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
Message-Id: <20261223-adsp_stats-v2-1-599a83a8b87f@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAEr6K2sC/22NQQ6CMBREr0L+2pK2YgFX3sMQU8pHaoRifyEaw
 t0tuHUzyUtm3ixA6C0SnJMFPM6WrBsiyEMCptPDHZltIoPkUgkpCqYbGm8UdCCWozoZxKzksoY
 4GD229r3LrtWPaaofaMJm2BqdpeD8Z3+bxdb7K54FE+zYlhyVzrPCyIsjSl+TfhrX92kMqNZ1/
 QK9V/rSvQAAAA==
X-Change-ID: 20261218-adsp_stats-7e65cee4902b
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org,
        Navya Malempati <navya.malempati@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798044238; l=1480;
 i=navya.malempati@oss.qualcomm.com; s=20260423; h=from:subject:message-id;
 bh=E81JmsuJTo5h8cnmkyj2zraoxWP0W6n/zIh94VoYbZc=;
 b=+jGHV1ZNBmqQi9dbJSpAIaNEPvHGD8yUsONCYPZhJyowmD51qYAJlPGL8V9EUT3T9IYyOkC8S
 KVZ9HWBc5ByAe4HjbG90VqptNaBubIMcQsHyeTTzMWR18T1h+tHEpCF
X-Developer-Key: i=navya.malempati@oss.qualcomm.com; a=ed25519;
 pk=XWkaQ4rYqw3tflaJ4YH+9iUHSq1kn9eQh+CAbSvNrdI=
X-Proofpoint-ORIG-GUID: G6n1goF_Pbc_2wPgX7PQ3Eqxr08h6LXW
X-Authority-Analysis: v=2.4 cv=c/0+0h9l c=1 sm=1 tr=0 ts=6b2bfa52 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=bC-a23v3AAAA:8 a=CAmu_rbMpJli5KKRmMIA:9
 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: G6n1goF_Pbc_2wPgX7PQ3Eqxr08h6LXW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA2NCBTYWx0ZWRfX41MDn9Wd3m1X
 1CieEfNaJINXj08hfkxmJFfzxCxhVKXH3p2EVOTC6+t0nHWEhlqBN3XzqCIlpYI7/0wsYpveFge
 AIlM48VgNlsIFmbkuOvtRqtFqlTCRL4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA2NCBTYWx0ZWRfX9gu6pJ0Uaiv2
 U86dsN+lQSwPODde2GYs6/plfjtiYSw5lLxddo3mF7yT+nDVRTJwWC1w8y/Y/nvDTsqzMLAH991
 IIZWWAQJHRX4Tp2ot1COmouAaCxqcooo7DUy1MG6G5xW4YQ9gF6YnS8seKy9u1Bfh2RtZClrHbm
 tlXfo0Tl0Fh9HItT7iBZmNUh70Yi0tT/9LI1HaXGSb0JslzxnSxsNvOIpOG/lbgDgdzFlLNJ836
 IuLwCdUvmXTNecVjBTKGLJEag2LcuNk9cOuGnbHRORV+yKtTP+l3S807FqNtoXrtpgv6IW6YqY9
 5XVaJe9kU9blij+aMti2PH1dkf9Ga/UoxwnTHXmJ4H1uGMv8yoRDYyXTTc7fxI+CG8t489jtLOv
 7UKQbdGjTAlv4gG2y1Wcyvj6wEvlrfpWQmmLdjjzN8ORCDeSOqWeYV+rHW8nYipVxhNRao8iO3n
 h/e5MJ6TKItWCEQ1pKg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230064

Two new ADSP subsystems are being added to the Nord SoC [1]. Add SMEM
items along with PID details for the newly added ADSP subsystems as well
to read their low power statistics.

Link: https://lore.kernel.org/linux-arm-msm/20261221131007.639348-1-shengchao.guo@oss.qualcomm.com/ [1]

Signed-off-by: Navya Malempati <navya.malempati@oss.qualcomm.com>
---
Changes in v2:
- add more details on adsp1 and adsp2 subsystems' addition.
- Link to v1: https://patch.msgid.link/20261218-adsp_stats-v1-1-3f90e6a748c2@oss.qualcomm.com

To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
---
 drivers/soc/qcom/qcom_stats.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/soc/qcom/qcom_stats.c b/drivers/soc/qcom/qcom_stats.c
index 2280014d93d3..7db64e02e464 100644
--- a/drivers/soc/qcom/qcom_stats.c
+++ b/drivers/soc/qcom/qcom_stats.c
@@ -43,6 +43,8 @@ static const struct subsystem_data subsystems[] = {
 	{ "modem", 605, 1 },
 	{ "wpss", 605, 13 },
 	{ "adsp", 606, 2 },
+	{ "adsp1", 606, 66 },
+	{ "adsp2", 606, 130 },
 	{ "cdsp_nsp", 607, 5 },
 	{ "cdsp1", 607, 12 },
 	{ "cdsp_nsp_1", 607, 69 },  /* newer SoCs (Nord) use a different PID for cdsp1 */

---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261218-adsp_stats-7e65cee4902b

Best regards,
--  
Navya Malempati <navya.malempati@oss.qualcomm.com>

