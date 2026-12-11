Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011102;
	b=EHaCIkxpo8QvxLSy9FLBqYBRU5rWiBG/OuAbwPQoICtgUuGjiOu8GMdPNwMvdMCn3FfW
	 rbD9jHNWqqfm/cd7GfXtkbfCnTIAMDEPAoaTNUP3M8gZ1HKPUGxmLEqNTiaeaGVXYAMU/
	 2zI0O0hzwX10WGhBzoOV2HFNuehhAi8mfxl/W5OYVQH4PY12vx9shYnvGTo6sNTJR3mtj
	 4bgFl1KJUAgeulm5iRNAi1o8gr7AhOZFetKG66MsRML+bdJr3rXo8TYFRuNavPhOb+/IW
	 oCDW0fkbRa2v3LwWiPe7iM2cbyPLoSNyge+q+6Q58K61Dn1HOmg4STWMBkWJGx6UT1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011102;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WtoG6LTkEZuNK8uIIla48+1D9RlekrfzgvxeEjxsLJI=;
	b=5punIl0fPhWVXgMNwvoaxQYhy5PHaz8kfD8vHpGedLQBs4G8cLdZZB5P9ehEajgJSrCT
	 JywO+sha6Ndntg3e+sRShsNmMTs3JiIP/JGlWjGdibKH9JNi8GWY3p1UF0XQCiYHuM388
	 hE2okWlR4NfdfqGICG8wDIoN7RgcQq85sNJeaxkeZfHNOpE/jAZVqF5DIYBloYOTqGM3H
	 YmsTm9iCkqzETzRB1xrX5VR6A7nCdOnt+6wU6/c24+Sstrk3JbWw1jeTZd+xOjC20LdMO
	 epEcHfrVFDlj4tPMIfRBnHqXpoIrVuj6YEHY0oxIbsikycjHplCB2FuSnW99sJKST7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZOa7ZRl9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MdrmkeBq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5148606A681
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 17:45:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5148606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZOa7ZRl9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MdrmkeBq
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGuK7h2553283
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 17:45:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WtoG6LTkEZuNK8uIIla48+1D9RlekrfzgvxeEjxsLJI=; b=ZOa7ZRl93TaDB4a9
	C8wnSnWyoCZftBAaFp7HkajRvN81RRCGyNmDAv68hQcRGmITurVRrAgMnNJo1FXT
	3GTdmXoPixqVblmF1hzdYn25zoWOM6lAIyjWLxeYD8+Z78fkMX29eHUqQjVudT+W
	Pt5cZyS6lodB1kNJnDH5hwi97/TxcNvkRgofERvGOqFiamsn6EIAW2e9GcBONbT4
	ps9RR+cHFLd6hRm3XpLfcz0N6aVK+JmgeAIPDOmDbVlliXQZVA2hp+9FoImgpuAS
	fg7ZMdxJ42Ljb+6SKBcRMI5FyA9fO7tWOEzfj0xQjJK+N5+i7jxgh2OCfpvJtiq9
	63pl5A==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf2j7k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 17:45:00 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e052d513b9so903391b3a.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 09:45:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797011100; x=1797615900; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WtoG6LTkEZuNK8uIIla48+1D9RlekrfzgvxeEjxsLJI=;
        b=MdrmkeBq7bHd8w8bKY/VVylxN0XvRv3usRAbblkl27kdo3TQGrb4qDQc2MVxFJwtzZ
         iMY5OOCNH9VPqQTlLh72qDkcaBd1hLI/G1cT48FMCbbIIWGrn2kObXTCLOdN2pubZhG6
         OnxfAE4blYYy9heLP4U9XPmEMlA8lFBDd6yVdv4Fv+kXBbCYg4B9oe9i9qkw4HCDOftK
         rvmaz0bPxmt9Er07HC19W//zZheSj7so7P/fLW0jAYhP3NfY7YsjYy1eGqxOU32L06lx
         jgvwmBRcXBR+1zLTMR6yPwKuAwSyoZMULwAS4boN7riU6n7BYPv5N5R1pH1qLosEtaEJ
         2tWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011100; x=1797615900;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WtoG6LTkEZuNK8uIIla48+1D9RlekrfzgvxeEjxsLJI=;
        b=NqJF0cjdMBuYIjp41OZ/1FivLT2uu1BKHeGsoisB7gZruMqh4Yajoq7GuCCuvFbVPc
         p8LMbo36E/r+VrqAc0SELWK/XIMySmaKh1LMXLP7RPFJU0RN4ULN1j9+x7P1Bc13L/5R
         hbSjE/dc8Wc9VEK74UNIyFELYF9dF3fS3jEGf8yX5vuj8jqSlqJ/1FAJqF//eJOKdIVi
         7uLy0sEW4St4dhvYwCBNmx/D0DnIO1JxVLtLnCzbSS/jLXDADnylRCICfBsOw+2W+qAu
         VA0qreT3sYJNXcuM8M1yGtr3eEelsQXgMGP4d6YEjV+f3kLJiNNqXzzKTTv/za6I3jVo
         boSw==
X-Forwarded-Encrypted: i=1; AL+hErEZbtSuwsu4k25Zk/jTsivYB1wgwjKmRcS47FpbRRmBqSVqNUZGFzhWZoxSLiHdzZVIDBl85VLr2WoDzNOz@vger.kernel.org
X-Gm-Message-State: AB4q+uEFSmHTeuP53WurZenoHgHLokwSIg3xGplHo33AQAjWr+xhfOGz
	PLkQWT/+RhjElfywJvNTHWq2hk2tii/xAWVzNHErI0uNtoX24YQeGAdI6cKX3VvzY0D3lo+vAQ1
	bNlF/bSYrc67asfhLuRT2RI3rqOq9ZyNmYwjsdht80LzmEmEw00GQQUWErbSlr6CCw590
X-Gm-Gg: AZFdTZcj3zhn1qVY6Dg4TNGQWtdgPbAU6sNtvjTwTiMy4FdujSm9CDW8/6uAElGWs7E
	ff7KJX8JrdgPYzSg9KV9AqOKvlJcbae/8x/FcLeTXock6/JcHwXo9Noag/dySF4mHRvz2Ik803w
	tE/WVjXJ2hHpWcLU+yVUXP0RbGmmZhwF4ytm4nnx3j9yYJRlREiXBS1Yt4KYXx5iyFVfgkZwVMA
	wPvxFVzC1OSF2s9iZnkoS+DpP8TT/2UfQJj9idjtYcKF27UIdNlZWPAim3cfA07LSQuI+WbVlC3
	9tMOXe3R3h/dXHHW/Xrk/7hMfQmUOTQ+8PK0Yga5RJ9lwU7Fu58MjpI6WLkHuPzwDxsrHBpotTD
	eqBfv9e828sOC7f/zGJ5RM7+CNR4Hb6G4O8VXJbNJPOKAX0Pc50iPt9DM4Nslhf+51/Na7uTsH1
	bskGSmhOg=
X-Received: by 2002:a05:6a00:1882:b0:8e0:d480:7fe with SMTP id d2e1a72fcca58-8e7c876b04cmr3571904b3a.55.1797011099718;
        Fri, 11 Dec 2026 09:44:59 -0800 (PST)
X-Received: by 2002:a05:6a00:1882:b0:8e0:d480:7fe with SMTP id d2e1a72fcca58-8e7c876b04cmr3571872b3a.55.1797011099111;
        Fri, 11 Dec 2026 09:44:59 -0800 (PST)
Received: from hu-ptalari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f25506c7sm2236549b3a.42.2026.12.11.09.44.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:44:58 -0800 (PST)
From: Praveen Talari <praveen.talari@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 23:14:31 +0530
Subject: [PATCH v4 3/8] soc: qcom: geni-se: Remove OPP rate reset from
 resource deactivation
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
Message-Id: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-3-7b44d4c13aec@oss.qualcomm.com>
References: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com>
In-Reply-To: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com>
To: konrad.dybcio@oss.qualcomm.com, Sudeep Holla <sudeep.holla@kernel.org>,
        Cristian Marussi <cristian.marussi@arm.com>,
        Ulf Hansson <ulfh@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>, Mark Brown <broonie@kernel.org>,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Andi Shyti <andi.shyti@kernel.org>
Cc: mukesh.savaliya@oss.qualcomm.com, chandana.chiluveru@oss.qualcomm.com,
        arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-serial@vger.kernel.org,
        linux-spi@vger.kernel.org, linux-i2c@vger.kernel.org,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797011074; l=1581;
 i=praveen.talari@oss.qualcomm.com; s=20251114; h=from:subject:message-id;
 bh=FGIyERAqsbbRP7iGbIsgkZqrTT9D47Wyo/EcgKvWYMU=;
 b=BELVS9V5ux8x79goFZi6vpTWkvl9EZApXcj23pUY66QGMpB0MgarAek3jrQpiDCPOExlO4u68
 vXnMHLprKgpDIZ919YAf6SBhKcHz65efD0WCPEbRurtzj01bd63YWSA
X-Developer-Key: i=praveen.talari@oss.qualcomm.com; a=ed25519;
 pk=NGK/88fjyHXgfhIKwag7+uIytOmyOypvZ/hDFaYPEss=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfXxQ4XY9Hk5GEE
 dhhshnWP8qc932s3UdvH4J1n5FW+OB9mPd25U3gv4u3/Yjam9azf8oA8smQ1NW6CQGGw7U0ODwG
 Y563X63yywMFnYyMDDnfaw4e7gH/AE8=
X-Proofpoint-ORIG-GUID: p_7O4DhgfAEod-bWQd6uXwwimT1nM1Ug
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX16SeF8DdhtKP
 XVZag6JVhBKXV3K1098HNr6IFMLbYLhU8v7SSpu9Yv/TG7FF8CjjKplaQGD4oyjcYg9lIAtTLV3
 r3+p1kpGQ5f8KcHePBFF208apFCLNsL99ntVkf+o+2gTqSLirCdK0nJvZekDUyZwJtiasgyr+yu
 rWWz6Vp7hqq8u2UpZe3KTBJ7SO771fmoOLpMUUuvpxlw7a+hwwYxFhedIHmfjFOnjbW7OAwcS20
 yDlgza5/664+ohZdpoYu+WHsNWMmIYXHjiUmg5bQCz4UcGCkcdf5N4RJD1JeWcnBxK9dYrYshvs
 EsbY3VlLKOXDNWq5L7it2PAp/NJJRE5TFl4zb14fZPPmKK9sMXnuiu4sXPwDFnpzYHo0Q3d+jzf
 NaxcK4FEg4tJdkHZ2yjQ+COB332dfujOYjaeFMI441PJJvdLXaugJap6eCo9YWu2M9FSpV1VRtn
 0tIZJkIBZlXOH8FDjKw==
X-Proofpoint-GUID: p_7O4DhgfAEod-bWQd6uXwwimT1nM1Ug
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1c369c cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=dehDsB7WAhqrwfXEkZwA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110070

Remove the dev_pm_opp_set_rate(se->dev, 0) call from
geni_se_resources_deactivate().

OPP resource management should be controlled by the consumer driver.
Additionally, clocks are already disabled by geni_se_clks_off(), making
the OPP rate reset unnecessary during resource deactivation.

Reviewed-by: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
---
 drivers/soc/qcom/qcom-geni-se.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/drivers/soc/qcom/qcom-geni-se.c b/drivers/soc/qcom/qcom-geni-se.c
index b9f6183b68fc..31b525ea8f7b 100644
--- a/drivers/soc/qcom/qcom-geni-se.c
+++ b/drivers/soc/qcom/qcom-geni-se.c
@@ -1056,8 +1056,8 @@ EXPORT_SYMBOL_GPL(geni_icc_disable);
  * geni_se_resources_deactivate() - Deactivate GENI SE device resources
  * @se: Pointer to the geni_se structure
  *
- * Deactivates device resources for power saving: OPP rate to 0, pin control
- * to sleep state, turns off clocks, and disables interconnect. Skips ACPI devices.
+ * Deactivates device resources for power saving: pin control to sleep
+ * state, turns off clocks, and disables interconnect. Skips ACPI devices.
  *
  * Return: 0 on success, negative error code on failure
  */
@@ -1068,9 +1068,6 @@ int geni_se_resources_deactivate(struct geni_se *se)
 	if (has_acpi_companion(se->dev))
 		return 0;
 
-	if (se->has_opp)
-		dev_pm_opp_set_rate(se->dev, 0);
-
 	ret = pinctrl_pm_select_sleep_state(se->dev);
 	if (ret)
 		return ret;

-- 
2.34.1

