Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797562064;
	b=rfZMK8em9Sb55jrSjXTtWZKNQVCeviKJIDFT14b+mE73YnMm+XqgRTNfYnNLZhfKMfgz
	 XwEcdZF+TguNYlMoI8jOlQWLLMzsH/lHQEWFV95Wq3IfzQ/eMGHdjwj7IysyovSUTC3lP
	 ikwxhEPYXEZK0Fv517iP5lxZG8XHHbcXfHLt5aN0N6Jms4zCTjJiKWWQVwbI0Q/Iidlqq
	 UzqumBwPrqacIsaR5rkMjC1stbtAwb0u/+in4rX0FvOa3jkgPCT+uLL1G32rgs6sHyp8H
	 iRIZhRKx/AZe2jeX806m2RTU9zusHu/UZ+R2bOC6wJUaAsExpDqdWczjw4u/nzxGMZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562064;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lhn1Rk3M95qrG8KKG6V+YAhDNs0Zijt3AUkmThVJkkQ=;
	b=TJtt4FiuHxTHKyElKuNf4MudfktvT0MB85cys3mwXfhZCEQ0S7u6Sn4bL9SQYMoXCYxm
	 pI263btQb+Q+o7R7/p9OnCYj6ubl1XnalgDkcnHYduAJABqBwOYi0K4C7FdRmokN9rsIo
	 w2wda1gGFIQICsk1sCXSPcWpXQDgpnkX4u16IpJW/pJ8f+YXZ+JU5Q0Psa1GbLTzmRYcG
	 W6cJOa4TB6Itp330WvgFuD9+5821/MPee14MKwkxfzGSsNp4ofF/gMmLh4Y8y51uXdjOz
	 t7SxjPv9On3esu0N80GdWoRQFbl0yyfy0MBWEn9PF6hV5YRNVvictCNDuvbNiSouq9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hXCSeHav;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N4hsGe0O;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8442606A31D
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:47:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8442606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hXCSeHav;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N4hsGe0O
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHNu6Yk811217
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:47:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=lhn1Rk3M95qrG8KKG6V+YA
	hDNs0Zijt3AUkmThVJkkQ=; b=hXCSeHavFgpcxWVx0ZoEYONsEdR27uMiLGZXi6
	u2dOoyjJT8FPCOzATJc73ywRzDeDdZGRXg+hoOXWMcupNle0FiNY4nZPX4cWlY5h
	XBLomCZKE56pqHIGQ99AuNcmKc7pBBuyL5jzaCcBsPKlPu9+j569Lnwooax/iyLY
	R4Wi/eM81GkFVHx6NfKJsugA7adSnL2fzJyX2FCzHUmm/etJL8M2ugrC7r5ETk3v
	CXbDYi+XtKZj2zPI8VntCMBHj3lcuD+J0E+R1dc9t5ueHMbZkclm3AshbFUcU2p4
	+mdrf83zHV0hI9rEmOxxJFhVQyY3Yy+wJ6AtXfoY2b2NMZOw==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhq6aspf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:47:42 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92135a58c91so30307626d6.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:47:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797562061; x=1798166861; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lhn1Rk3M95qrG8KKG6V+YAhDNs0Zijt3AUkmThVJkkQ=;
        b=N4hsGe0O5CuhgSZibBMConUHp1sHJDKt2YCjFe1vCfSqc++fSoCEsX3pTil71/E9F8
         njU2HCZcL014sZ8/1d8j9b/DNB68U19dxkDMStSe0WfBcC28wGqHmiWT02k4P9DzsTun
         noMJ+fehbOwUp2cGQ2UL4yz1sh9EoCmAZpFE3x1/lyUEXyOWXW8ATXXRbGi1qKy7jtn0
         vqzeYxaoO6gUSLvsIrjFd5pyqeOY+ggUQF0zEZd9Sm1jaKidMCWftyvEtkihs6dEdqne
         utrbd4eCNhywe+1dLB7FDV7wUeNENf0CH/qZPaMou8YJUrkJlFFf0Wbe6iQGj6Bkbjrq
         P49w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797562061; x=1798166861;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=lhn1Rk3M95qrG8KKG6V+YAhDNs0Zijt3AUkmThVJkkQ=;
        b=zvtqZcgYvoWKSvWIdrpbBEn3lSDY49jS9j/DU5+mZ4fB6o31f50M/4tFWG9kEE6SmJ
         6xYg05aUN+Y8rFOvROMx5D3hRSQbF+Cur6YLg1onTaO7ot90bQPE2q0Xp6jaan/vAdHc
         4fo+gUiJDAqMMLjJeCQtSaHLTznfjQyedElXgkY1zOaTrPnOos+HbzXLDZvuWF/MZwc6
         scoq7K/jkhkLjOPlkpAiNEMck32ax9mSHCVia5VBKqoGSedXK2jVMeL1GXxR6uxTLqVW
         S/hMuxv27lleKwLeMRPBuG45GDgYjsXWyxplFT6u2Cgwp08CIK4iAT0JBql8fBszH0ec
         +K3w==
X-Forwarded-Encrypted: i=1; AL+hErFXQ55/sjpH+VqbIPwa7pm6oGkW2vA5wnEVtfixrzu1F4EZ1KRBMIa7eNgLXfkD2PwNdEy77XZgA8yPgswY@vger.kernel.org
X-Gm-Message-State: AB4q+uEW0JvWaBV2SJ+fbafuv7OLU7xIKjRBoslrGFStgiyYmKYyuZdQ
	p2uvGoA4XsU6ivLQoWIcMKUnL1dkc4SzIAa7f2oj4BsVWGjHIkGjBK+dE29+B3szCbHU97fj7Vz
	/Q3QNkB1rb55GJFWbKDbKcSxC0y2GZiMz+rDdUP5cHPu4XliiY5f3G+M8barfG07kciOZ
X-Gm-Gg: AZFdTZc71SxoJcgQn1HXPoF91X0dbEwMifVgt1xK7EmAzFhiOT3aZDHOZHeA958DBdF
	S6SRLgxXsUirj4knEb+FoG5i5XYmpN6j4Nlr2wryKKNScqBjeAIToJlwdsbMz3DpK5zYEKbawWo
	54GicAiVOtJPZHCePQd2ALwIZNR1eoA0gJyp7nyPSskpH/+E/IgiBe4yKv30W8vi5T0sj/m3Egk
	pvUu1zle0vLFHxlWaq8xbnjk3Enq2sWVb2B4DTQvADL01GySaZffGq+CL+uS//5WpgXsURJxcEw
	rlGvppLFSqQRsRqPlICzVgmZfZdGEGkrmmFrgzGx1djkhHuLbtKwAQrpCnulgbeA3jKDYS23uW4
	DTEeLlfW7wQDDclRpvGp+l2iJJJL0mw65MFz9VPMsCDyGzl5f18JQNhZjJOLBhk1nlH1+w/aQ6I
	5f6+12G0FoNEUDDEYkfBU4zFSIcl4tZw7o2RtEFU+GfcyOJPyHahA/iSTQ/IIAkQV+UiRIECm0
X-Received: by 2002:a05:620a:4444:b0:94f:1ae8:1a2b with SMTP id af79cd13be357-94f1ae81cc3mr726271185a.21.1797562060851;
        Thu, 17 Dec 2026 18:47:40 -0800 (PST)
X-Received: by 2002:a05:620a:4444:b0:94f:1ae8:1a2b with SMTP id af79cd13be357-94f1ae81cc3mr726267785a.21.1797562060379;
        Thu, 17 Dec 2026 18:47:40 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040cbb2sm2099291e87.60.2026.12.17.18.47.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 18:47:35 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 04:47:30 +0200
Subject: [PATCH] soc: qcom: smem: fix the check of the cached entries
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
Message-Id: <20261218-qcom-smem-fix-v1-1-890715173529@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAMGeJGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0ML3cLk/Fzd4tzUXN20zApdIwtDSyNT4zRzY7NEJaCegqJUoDDYvOh
 YCL+4NCkrNbkEZIhSbS0A3lTEJ3EAAAA=
X-Change-ID: 20261218-qcom-smem-fix-2819253f736a
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Sudeepgoud Patil <sudeep.patil@oss.qualcomm.com>,
        Sarannya S <sarannya.s@oss.qualcomm.com>,
        Pranav Mahesh Phansalkar <pranav.phansalkar@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1546;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=3Tsu2L19fZ+ayCnuAwUwCCCu6gHwrsLKG8wvHX7zn8A=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJJ7DrDRLRqnIMfu6X5lt8tdyURP4RgLJx/YE3
 Sm2nFXvMzaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaySewwAKCRCLPIo+Aiko
 1czyB/4lOsa9XTRsp1P+6pCbX6F7tY6ItdbJ64OYXzKAKFE7+mpog+bCu+8563gb7fPoRnIgV+E
 Ssju90wtawuqcxwTJKnilBgOO+ppv/WJaIlWV9/yNVzwsbFUmyo8IeyFPxR3clVl69PFYHJVEG9
 JyPzfAITcD3Tvc80+JZHpQykbX1AUtDAUhEgRi3RwENN0yEsL2/XhxmFp+ch8urmNirVAUZJf/Y
 U2GDgHo3eKOiwCx0mHxKOTQ90mtc0CpEY3Uw1CD/zh2vFytDlGqSphQAvQKoT9j8a6gbrHTszlR
 bVox2Prb9VYKY803hfvvxWSMeL+bdHvc2tU2qIwLfKNZykqX
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxMCBTYWx0ZWRfX/uhehkj8DT85
 boXTpN6da365p1BuZ4ZRzGuNR/c/+LJZRQARh2es8fen6YZ9z7/NzJ4X6YHtyQAf0J0ngZNyYMS
 ps7lfCayQr6X0L8HK/Ojooinuk2yeAwUtqD8/128i9O1YQzajFilCWUjUbgIY7DP6G58EWywd01
 y1BC8YYP5XhdMPpX6cARrEeRUZGz8RvOAPdy5C78Vdxvpub1xmrJECNB7YCskQtta0RmVfktqWf
 meIhYIfGrrS9A37M1lupmmHylG6WFYc016MocId5JLC+Ylhmhc2VWF9/fVeHTarJgX9GlXnPxTl
 5nE5q1NOQDJHWN4qLZR8zkbHtq/tKHrhcttzR6cE2iaFCCCux2kzIuvGcDStFkH3TK6JDI3sOQd
 K5fd0rKMxMY/zbu9cv1iDDsTiheYqpVoVck5gMg656DXbh5E3zxIsLdeO+VRvvXvMERwQ/ALBSm
 vQ894Q3XJGgv+46EeOw==
X-Authority-Analysis: v=2.4 cv=fK+sTpae c=1 sm=1 tr=0 ts=6b249ece cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=fAEGOQFTYKLCaHRQ16MA:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxMCBTYWx0ZWRfX4KBpg+oFjCg8
 /ooLUImbMMuwVcTmIvYtXVoVwMFoW1MM7N7SynwNYvla1ZZIKUu0hTtiDABZPkCO8v7pW+uY7e7
 pYC+PbEHILeIBE4GXfNkVUZzScm3CJA=
X-Proofpoint-ORIG-GUID: w3ajVGoiwbriWiL4xmbEawYBxFETO3jy
X-Proofpoint-GUID: w3ajVGoiwbriWiL4xmbEawYBxFETO3jy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 suspectscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180010

On DB820c looking up an item that isn't in the cached list triggers a
warning, and returns -EINVAL instead of -ENOENT:

  WARNING: drivers/soc/qcom/smem.c:710 at qcom_smem_get_private+0x1a8/0x238
  Workqueue: events qcom_channel_scan_worker
  Call trace:
   qcom_smem_get_private+0x1a8/0x238 (P)
   qcom_smem_get+0x2c/0x38
   qcom_channel_scan_worker+0x80/0x2ec

The cached list grows down, and the header of each entry is behind its data.
After the last entry the pointer is where the header of the next one would
be, which is always below the end of the list.

Take the size of the header into account.

Fixes: eafcc97814ae ("soc: qcom: smem: validate private entry list walks")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/soc/qcom/smem.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/soc/qcom/smem.c b/drivers/soc/qcom/smem.c
index 78b9d8b9229b..b63797188c07 100644
--- a/drivers/soc/qcom/smem.c
+++ b/drivers/soc/qcom/smem.c
@@ -707,7 +707,9 @@ static void *qcom_smem_get_private(struct qcom_smem *smem,
 		e = next_e;
 	}
 
-	if (WARN_ON((void *)e < (void *)cached_end))
+	/* The header of a cached entry is behind its data */
+	if (WARN_ON((void *)e + ALIGN(sizeof(*e), part->cacheline) <
+		    (void *)cached_end))
 		return ERR_PTR(-EINVAL);
 
 	return ERR_PTR(-ENOENT);

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261218-qcom-smem-fix-2819253f736a

Best regards,
--  
With best wishes
Dmitry

