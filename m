Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441445;
	b=fEvA3asIGBBZWhp5rhwxyZU/7WUpw0V5F0WRPA8I9l0E2YhRyxIKpO/w/HjkPd0dW8Wi
	 lz+ygZAH2wTZoRgCUcd1kdGDy7hxO/9wO0sTH/zhPzzH7A1hSa7lapwBwKKsQIvqFxLO2
	 cDP9PVpm9TLpaj0OU+WaOy3R71ZUNkWRQg7BRCySprGaAXmLtUamtKGD9Mt2wbGdNe+s7
	 kXO3d3oSP1mtfnvwBXEcyS7Puu+AVUxRekzi86IjsSI5Yj+zxGypOFJxAHYYPKMyyMm/u
	 GAgqyP4z2CplMRbRQ/OnbfoVL/IVRWJ4FjVEIoxSIJ9Gw/MgPQnCM9nsH4Ks/zyPz4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441445;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4VA6pCpvghVrVEXQmJwjnOeHzRS2zKl0W+5I1GXYAK4=;
	b=KhLrPqn72QoeLwwtyu14/kPr+lmV7O+xOYmYkESqi83tHODkyPToOrz9OkiDriguniwf
	 uF1Y20D83pz2AnBupPUoBS5jm5UW7bBAAO61uRfBxYJNtiMlCtE3XvyjGWhKh0jIh6JLM
	 6ZVvJA9SUeSxuanLj86UIlfjDgSuRIAZm/3qcWvaVo4fC1Ynsw3DTW5sUC0cvEINEEwdC
	 3j4oN49gFeaEtmxWXIe2I1TqvP2wwTpQFvzo0fIDtRFyFYR6+MDWMnKpJiLHEmP24A0Dc
	 ey752RHRAJ8pHMbzQc81Q4Q/Xxgk4v3mg2OHTtrd/ZgQ+DP0/JzEYvYIAISFnEMkXxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SJtdgQGz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KYZY1OIq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E319606A322
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 17:17:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E319606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SJtdgQGz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KYZY1OIq
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGH51kI450641
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 17:17:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4VA6pCpvghVrVEXQmJwjnOeHzRS2zKl0W+5I1GXYAK4=; b=SJtdgQGz79Gg4uKD
	wgi0X3IgnvRG+N568IeXiZpieiDSc3+fGyUBH4txOAZ/L6cr68Ke9tE9dsFXAOfn
	CyC8Qo0aaSwugztYYxAzgNHuMoUoJb8JvdV0mPtvF3cQ+uqfVX3jZ8giIVvDUiWt
	JtXAIVk4Cr2pdFo3C6wWMEPCIvOlx8Mm6d4sMYvLPVoQHmNPLSb+gFWz1URFilmG
	fGzi8F38P8IJG6mk1GCByLcozD0Dy5Hg7R7iflWzDWsmUSqI8CFycVhBTAQkb/fL
	cjxlQQTmUQXF/1uSkrv9g++C/GKwG7fNiv7O93/CaMNr09DK8TOCtLoecVe2NIlC
	dARROg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxg2dr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 17:17:24 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b58410c467so2935583a91.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:17:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797441444; x=1798046244; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4VA6pCpvghVrVEXQmJwjnOeHzRS2zKl0W+5I1GXYAK4=;
        b=KYZY1OIqjs66njPHXaxNMLF9CJOfTd51IavtyU0fz5PSJD4cnpSKtLjdVB4P4G7CxV
         5wpT+GQKtdBS2nQnTSAy/iFgqlmwFu5EOiGcih795/pq7nRj+sq68oH9CW1SINdku81y
         htT5SzAxArnNO8G7An7y5Idqxu1uS/L0BYzD7bj/Reje/KGuWoTzQ6PcogEM7KR9pNwr
         xGno72Gc3AM1GLXZ6cfWF1qdzMWj47p9yRikzT3M33zkK29IcBGtDuLHqJ9eKbd6cK53
         7vf5lADLhulseRnaH1nJx5t+4aMrbpwMEy4RBAfU2TAj8wAWUCTTUbIh7gyzEa/Q1s5B
         dRHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441444; x=1798046244;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4VA6pCpvghVrVEXQmJwjnOeHzRS2zKl0W+5I1GXYAK4=;
        b=Pc2+ZDcV7jI3AHrJPjloKRK0SqI/meiiOuvZQLmNqeIbZGZ1YcVJmmV/ycGYrw1IGD
         kq7KBZgbezByMxS/XyXFthmvDIJTL4eDlBLmxVseNakh9ttp9xXWnCbbcgYPgG2KTk9i
         B+oRwxq9Voc2roYASRhJ220LJjiAEExXwRWTZ5R849kXoKzjk9JT/va3KKeB2Dxg77YB
         Em9LUZh7Lk9sKRX5ladiy2O9H+Z9UpREDj+q3kqFbD7wQHEk3Ao8DHi+UJx4Q/iMO0qI
         M2kbZUVADo5inNQGt8IyQlURfe9V8vyc1kKLVKbHh/LnkZCrmrGHiKo0jerF4L9vbqsf
         8WWw==
X-Forwarded-Encrypted: i=1; AL+hErGr5cS7ab0jkV31XziZ29LZU7rHFKi5iCYj6vd7b7MWLNgFl4mbIhjGFmVNTdiet9jhtyYSH+/D/nUOC2Oy@vger.kernel.org
X-Gm-Message-State: AB4q+uHPW4+ZYo1WSq79ew8Gn/oFbK7RWvybLQ+RW2dAFT5K8M/DjddM
	1Yljvmvt0Azrg1Zc9o8gcI4FbRmHba0AE2Gob/9Yi+R1eRU4IWJlnW1Yxw3sjuBjcsVjwqcQjhX
	KwUL/3Z91OuLWGj7ui33wm+D/zCzV25RubE6BpAl57H935jMRKrH+l5bkna/7E+SXZ2VE
X-Gm-Gg: AZFdTZdI+PLbLuscDmlofIvOfFpCNv1mfjdhOfHBRIZtm/awgY0tqZIClLOHQpAJnqY
	BWZlxkfdvbbJgFilVM4uAWstpju09GH+7rbqbKwbZ6eAEPuEaJbcmPjP3AEBtqxPiRhG42pZ5zB
	i77V3iZ2qiNg3f5xfAoM95XYUJ3a2pwYwx76g9d7ieZgCBd4AGVRY1gKwF5h4rEbvvSe8Bg8k4o
	Yp/bTPNsU1UDJFdCJk8oncxUI3/YvXJ3v59MjEQ1nLzCPNNVTn7lMNqUOJ/fxpmMAN+ecDmVZn2
	Aj6f7rS5imKBytxvhHHBnxyrZ2Ryc6oGvfr1Kt52i4txt3bDbkJnmXdMrGP9CRnH0DXtpI8cd3m
	D/2+13xBGeJ8UgRTLaKnUJHWaLAzuXdO76vk44m9EFz6Z8Ms1Oh0RHELToh2XguL6oDlgLwA6te
	nuL7eMobLeak7Fpgq7PA==
X-Received: by 2002:a17:90b:4b81:b0:3b5:cef6:12b5 with SMTP id 98e67ed59e1d1-3b94ca9c7b4mr2725019a91.66.1797441443696;
        Wed, 16 Dec 2026 09:17:23 -0800 (PST)
X-Received: by 2002:a17:90b:4b81:b0:3b5:cef6:12b5 with SMTP id 98e67ed59e1d1-3b94ca9c7b4mr2724577a91.66.1797441432818;
        Wed, 16 Dec 2026 09:17:12 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351ee680sm11806311a91.9.2026.12.16.09.17.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:17:12 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 22:46:13 +0530
Subject: [PATCH v4 5/7] scsi: ufs: qcom: Unwind resources when ICE resume
 fails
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
Message-Id: <20261216-qcom_ice_pm_enable-v4-5-2c5ffbbcb1a0@oss.qualcomm.com>
References: <20261216-qcom_ice_pm_enable-v4-0-2c5ffbbcb1a0@oss.qualcomm.com>
In-Reply-To: <20261216-qcom_ice_pm_enable-v4-0-2c5ffbbcb1a0@oss.qualcomm.com>
To: Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>,
        Eric Biggers <ebiggers@google.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        Adrian Hunter <adrian.hunter@intel.com>,
        Satya Tangirala <satyat@google.com>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        Avri Altman <avri.altman@sandisk.com>,
        Anjana Hari <anjana.hari@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>,
        Ram Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-mmc@vger.kernel.org, linux-scsi@vger.kernel.org,
        stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: ftH-eqQxg1aNe-fBF86SnKRGZ0L2wMCN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NyBTYWx0ZWRfX3mm51ArHAmSz
 4x58VtsBYJf+9T7m167eYJ3ek0XrksDrc3u15yO4AlSuxdISrjtUGZBIzKQPFoClQQvLbUlRwei
 zh/qXoDKP22lEdtO2nu26JFlNNkXCNM=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b22c7a4 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=W8bsb4p8sh9gl6uokuYA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NyBTYWx0ZWRfX9bGCbfRhuhEU
 HtbZHBLnLyHn/6JrkTjnzDyGcn7QAn0W6kYbJnftEitgzqGsdA4fFQSAN445NrRPDZbVfolRykT
 ZFcA/4s2Rp1SWj932vcyWex50WtVHiHYyFotOBWENpQB+ghnc5z8t7avFsx9uEOIdMN29zq/Se/
 Tu4+a/xSylIrcx2p41TaujXcwF4wVv07SY0DehmvhqY9NwXn+5UAvPxir1GgBlgBB7PWGspFs3Q
 XuyqThRp1mZouUOPWT3vMJzEfH8G/C7frLZ9e1D6Q1y/nYFhea32Ad2b7AU/e5q5OXZSR5naMXg
 FPLFuuCkkgmGZ9Bj+58m/Ns5QQQV6DIZz6jKYptiMNd7FJn6S4qoMrkwz+2JkQM200k0FRWGUnm
 BsjbH20iz/ExARX47diCkYwx69820UU4mc73wx6obPXgC+nOXiNf02ouPpnopQoMJfDnW1YIaNY
 HE46wbq/wwlIDfUqmjA==
X-Proofpoint-ORIG-GUID: ftH-eqQxg1aNe-fBF86SnKRGZ0L2wMCN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160067

ufs-qcom resume path enables lane clocks before resuming ICE, while the
firmware-managed path acquires a runtime PM reference. Both return an
ICE resume error without releasing the resource acquired beforehand.

Make necessary changes like disabling lane clocks and releasing runtime
PM reference on a firmware-managed failure.

Fixes: df4ec2fa7a4d ("scsi: ufs-qcom: Add Inline Crypto Engine support")
Fixes: ad44cf1b2845 ("scsi: ufs: ufs-qcom: Add support for firmware-managed resource abstraction")
Cc: stable@vger.kernel.org
Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/ufs/host/ufs-qcom.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/host/ufs-qcom.c b/drivers/ufs/host/ufs-qcom.c
index 6afb8498b8c2..67de6c06f135 100644
--- a/drivers/ufs/host/ufs-qcom.c
+++ b/drivers/ufs/host/ufs-qcom.c
@@ -859,7 +859,11 @@ static int ufs_qcom_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 		ufshcd_readl(hba, UFS_MEM_ICE_CFG);
 	}
 
-	return ufs_qcom_ice_resume(host);
+	err = ufs_qcom_ice_resume(host);
+	if (err)
+		ufs_qcom_disable_lane_clks(host);
+
+	return err;
 }
 
 static int ufs_qcom_fw_managed_suspend(struct ufs_hba *hba, enum ufs_pm_op pm_op,
@@ -886,7 +890,11 @@ static int ufs_qcom_fw_managed_resume(struct ufs_hba *hba, enum ufs_pm_op pm_op)
 		return err;
 	}
 
-	return ufs_qcom_ice_resume(host);
+	err = ufs_qcom_ice_resume(host);
+	if (err)
+		pm_runtime_put_sync(hba->dev);
+
+	return err;
 }
 
 static void ufs_qcom_dev_ref_clk_ctrl(struct ufs_qcom_host *host, bool enable)

-- 
2.34.1

