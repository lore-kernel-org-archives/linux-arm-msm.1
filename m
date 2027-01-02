Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798899829;
	b=OylRsl9gTxgqUjC2G0sQ5PbNzJk4Oy8bP2jNiDpl2cB9l4dATaux4tVXh/4LApeKO9YR
	 rIrQLE9FE3AcCMRUns9ptcV0Lp0M0dcwpXYD6vUF6RRUyc3ML2WXmOYTamebl1l6aI8gC
	 VDN5EDp2Hc1NqzMSdB9kk/kkiFPBYZuVpjuW9+08dm0fWyoVectRul+MEqKnTSngYVBJ5
	 l67fy7G+1JjUgEfoFONtoZ98Ktqa/9wNfh1QTUWYGQCB/Jk24uzugy2dApTAwUW6eq5NF
	 e9z+l9uS4MHbs5VjYQBJTumLpbCcXAIEEVfL9euSV1+7KLdZi6DM9U2k1d/9jVmS8YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798899829;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=rzFhKjO77dEfcVu9jdpiJsrlyLbjBSPgK/BvXE/8xGE=;
	b=5GDvpQqjk5q16CrA9T0Ln1PTMevHg/TFJ/6UHiHLmrJ8PMvkev5czb3LaQGNhSb8DJmh
	 bADaJSeVMbe0LDy9Gq+DHx7euZWu8xPcmpRWs7c6tlZnzCpyg6nZ13+FRTvaFHzjhV8LA
	 2FcdLzuWf1AZ9he1g6puhwobFobrLGZ4CMpJczOGnGhosdldKOkaNKfY1BdMyufcBLUTY
	 L5PzbzAoOtWswTUaZLIM00oPYAlBHMMxIbmdqJ6OVa41aY2So25F12MqEDW4Nl7eGBSzk
	 8NY8O2g4Jvg5JRDZ6oKZxE2JcnWdtBkzq4h5Ivl50nJTjZr4cXjR4HFFhzdoGtbl6ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J1h2Maoq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hbCVcOO7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CB56606A31F
	for <linux-arm-msm@vger.kernel.org>; Sat,  2 Jan 2027 14:23:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CB56606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J1h2Maoq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hbCVcOO7
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 702Bcspm516306
	for <linux-arm-msm@vger.kernel.org>; Sat, 2 Jan 2027 14:23:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=rzFhKjO77dEfcVu9jdpiJs
	rlyLbjBSPgK/BvXE/8xGE=; b=J1h2Maoqho9bvdwF8vPLENVoYsROR7LPbJANoV
	EB2MXusHCR/MJZtg2A+HQzjfkKjZg6abLo/nElEttwUpkm5YR+6gvXEZCf667dsu
	nogEECYBgBUAyZ7C5BE7paiGj4kGIZX/tQRAXHAA57Q4vTXotiSl0Pc2ORUo0pDV
	wGYKqtQAuMaRz96t5Dr10Iop1tI3sq6fEop0JcmSHVBYNYmMQ45fO0ZvmMVODgM0
	klVJ9uzImYW+m06Rrsl+MCrESqMxh7fsGXnWKvs6c3vEbBalfIRInfsW1yHe2OBu
	T1lL9Z2ioBff/hGDq+Y2QrnCmYt81i3pyjq7TLodJVipkZ8g==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jxt0f0sf7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 02 Jan 2027 14:23:47 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-9249c29e094so154132396d6.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 02 Jan 2027 06:23:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798899827; x=1799504627; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rzFhKjO77dEfcVu9jdpiJsrlyLbjBSPgK/BvXE/8xGE=;
        b=hbCVcOO7kQ8eFilm9t6bLYOLxKxOwA6UGEEsLR0+j6g19RAmjkt76R6EYNz2EbIy8a
         jLWz9zEtr0wVF96aLnNCDKrH+vaV+QuARkZIG20XXU8WZE2ir6fBfUL23i2nXugyYVWL
         kiaezdPpdCo4jQloh6oxSJDL0g/f/Zkuo7DBzVdhpVv4f0CfdSmhUeobV0tgyClAGs/T
         idZYN599CoPEebOatjcyVEYQJkaxUu+m4xJPGFsv+xFHj+Lzn2EnrWtW0LVPGQUOfkeH
         8Twwvgi4xxWgfW3u8NHCabZMhcgmXL5rTLnGBSWGsoFKAYnkwS8OG/pRAwFypGrxIJqd
         vSGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798899827; x=1799504627;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=rzFhKjO77dEfcVu9jdpiJsrlyLbjBSPgK/BvXE/8xGE=;
        b=sEjgoBD5ByQug3YE2onj/YgHXYdTxbejVgM04MPYwVAgM9k+GDKEiAQFyy7B1NvUyd
         r0QKtqIf4aDWYbhuGyImPlRGHsXL2ScDPCPAg9f+N4MAucGH3kI7aC0sXnkIafF9Uwab
         rLEJX3dF96Y8qiuF5R7vwcGl6yyyny9+e+65zs4xti/cKoalmeXNMP882rDT+xsu+ly+
         Of/+2RUoZqB4Ap5V887jas8IOo4FXIPo+l2lLXelBI+VZqx/YmtVgzej9Bom0Mpl9vJK
         mEy4EqUOOX2v5dnGZ/ywue9Hkg8n2YESbdxa9trh2Q+uYKqJXKFI+G9LudFsUXGRhDwn
         xdIA==
X-Gm-Message-State: AB4q+uGGNU/GlBckNOK8dgpvrYQOMFWe1++KXpGq3U8Cl9YPWHLaIZMB
	HOaO0loOHsuATta2Z4AsVLYCRZm3ri4AmlBxhvtZO23KotkVBQqZNT5zMo6gALxHySZYZ/hWDsx
	T7v4m1OH2uQ4v7FrBXzH55TShACJiT7dHRh3KNSkZuYEuPYwTA+DaL/M2+fmOa/ZHpqvIvLdbsc
	Wd
X-Gm-Gg: AZFdTZctPgTAsIL45ghVN5ttK9+PPnX/NHGw56TMilcXqRQbj+bxLBvkyHzp3ec3MDi
	0BzAooSEoNUisutKXS/jwXwgfGypqW844hOU/4cAv9Doe8iMmA3bBAWx6W2XoRs6BjD9IsPkMH9
	FQB92OyJzqRaQGpIw44lYTKaKDrNtykbBk+aP+W+AZiI2F8IODln8JEBvyAkmLyU295ynLmsC6k
	W3pXbTP9akwAYBhhuf73Xx3SbUEgpGyJ3rKDK0nq0EGmMOamWwW+Vpy5oMxLFBCo0nT1A16tjth
	VZSCt/L3KDLNNKBdEA0QFEXITvtpN2uLI/1boVicSN8EbaWC587Oud9OqjTUNYZC6oE6J+GPugD
	7Eq6K6LvJnTJHs1wODvfIZg1Air/FOQlTv7MkNItMkZGh9JiJOMdeCnDjFbLLRo8+9W2WavqwQ+
	CNMmfLIxwzf6NemHeTDAzOAkIpY14pOG53IMnZV0AjygvP5wLzLxp5JKnGrwAamyuXSjMt2wD3
X-Received: by 2002:ad4:5e88:0:b0:923:d42d:b778 with SMTP id 6a1803df08f44-9249fcd943bmr612180426d6.35.1798899826685;
        Sat, 02 Jan 2027 06:23:46 -0800 (PST)
X-Received: by 2002:ad4:5e88:0:b0:923:d42d:b778 with SMTP id 6a1803df08f44-9249fcd943bmr612180026d6.35.1798899826214;
        Sat, 02 Jan 2027 06:23:46 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5d9c2bfbcsm4548065e87.73.2027.01.02.06.23.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:23:44 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 02 Jan 2027 16:23:38 +0200
Subject: [PATCH] slimbus: qcom-ngd-ctrl: don't miss the QMI service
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
Message-Id: <20270102-slimbus-ngd-qmi-wait-v1-1-6e22c381e8e8@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAGkIOWsC/yXMTQqDMBBA4avIrB1ItEboVcSFiaMdqVEz/hTEu
 ze1y2/x3glCgUngmZwQaGfhyUfoNAH3anxPyG00ZCorlVYa5c2j3QR93+IyMh4Nr9gV5mGdUY5
 yAzGdA3X8ubdV/bdsdiC3/l5wXV/8uy7PeAAAAA==
X-Change-ID: 20270101-slimbus-ngd-qmi-wait-f564bc60ce36
To: Srinivas Kandagatla <srini@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org,
        stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2259;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=LgD90mhXLDgoPMYPNWoCrd84r27Ld6HKMRCSoyT3p78=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrOQhtxgXbN/a8IdBZMioj/wiefLtv6lOkp+tlb
 kpqe/Zvv5eJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazkIbQAKCRCLPIo+Aiko
 1ewTB/0QngZ+LJ8gosVsemn7cpxJgB1VS8xkfjBqC8wxJYVQ9WrkUiS3kXG1n7k57WFiI349J6X
 ++fplJ/3YTLWOjgEWu3X6YAYhM97SE6wW8ptt4U2tzzUZyOtqh3QH+UVknjq907IqWpSOLoi/PE
 U06VMKjGDD1HBKLTowcc8wujg9s759823t708ydYnlBhKLzOjr2vV1cy7jtTpyxBZcJuJfT8/Bn
 BfUNv0zxaWP79C72/ds0pXC8eJR4zWsKxejmib9WcApUSwnMcZAD/k+YTHiX/02NoPeHnoxq1d2
 c3tpZdLxDEo0sc+W4I991Sxk/7QzN1ae98lH3oiWu5YJhHqz
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=fLOsTpae c=1 sm=1 tr=0 ts=6b390873 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=YY_-XKmoFe4A:10 a=s4-Qcg_JpJYA:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=l34j8fD4MSSAwuITbyMA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAyMDA1NyBTYWx0ZWRfX2cHwk+00Ysl6
 lRobH1ri4x2/jJNZeop+NFImRvFP6xkKaN62vhuLjV2emO4WcQLpX7sYOu7LIclFO384vNa1k+i
 TI6UsKvHRQAwlW/PH2NYC/olWtPy5zI=
X-Proofpoint-ORIG-GUID: e9dVJKkMvlGp2FBjSo2qAPTa100LZ5oL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAyMDA1NyBTYWx0ZWRfX+wMfyXyeZmHx
 Qsvf5upDXDzlSDIRgAQ8KhVCzNediY2Rozc99HoNmd9RRCDDcD9MekR+8ywY91O9TFrxFVAk77M
 1epgXutu0q3w7ukUwJuFkIIRp4zx2BB+mE51ZDtW1srfndzrrZBT6s6zs6Ca6KFlFPFRSUIvT+f
 d2/v79lX+fIWAtvewEAl7SUH9hhN5fcdF8p3QIlDo4gav0/wxBqu5mQhFl8fIUd0KYSiUIqK4IM
 FI9761uGslxcJ0LBzrKV4pHInPmkNW1IY8u/zj5+aKVh3lMhK1Iw2F0G72svY/tOwXuzLE+eqEs
 JmX9utIXu/xuLX1dTlTvIBoYE0ju6R5kJ7huNaT2UBShAjrkb9SIxzVi4WwmSEPFzQ8DPhZAzjv
 J1glbiTIgHaIQ9/AW2/xNnKSG/SrnyfUTn8o/CKFWzEfLb/UdccwnuVt0fH7wLcR2o52HNVXIoZ
 uyXsxGPpbSzt5ZGYeQg==
X-Proofpoint-GUID: e9dVJKkMvlGp2FBjSo2qAPTa100LZ5oL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-02_02,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 priorityscore=1501
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701020057

The DragonBoard 820c often boots without a sound card, as the WCD9335 codec
on the SLIMbus isn't found:

  qcom,slim-ngd-ctrl 91c0000.slim-ngd: QMI wait timeout
  platform sound: deferred probe pending: msm-snd-apq8096: SLIM Playback: codec dai not found

The controller is enabled after a notification that the ADSP is up, if its
QMI service appears within a second. If the service needs longer, or if the
driver probes when the ADSP is running already, the controller stays
disabled. Newer firmware also sends a PDR notification, which hides the
problem.

Enable the controller when the QMI service appears, unless it's enabled
already.

Fixes: a899d324863a ("slimbus: qcom-ngd-ctrl: add Sub System Restart support")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/slimbus/qcom-ngd-ctrl.c | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/drivers/slimbus/qcom-ngd-ctrl.c b/drivers/slimbus/qcom-ngd-ctrl.c
index 9edeeec146b9..d5318bbea629 100644
--- a/drivers/slimbus/qcom-ngd-ctrl.c
+++ b/drivers/slimbus/qcom-ngd-ctrl.c
@@ -1459,7 +1459,8 @@ static int qcom_slim_ngd_qmi_new_server(struct qmi_handle *hdl,
 	qmi->svc_info.sq_node = service->node;
 	qmi->svc_info.sq_port = service->port;
 
-	complete(&ctrl->qmi_up);
+	complete_all(&ctrl->qmi_up);
+	schedule_work(&ctrl->ngd_up_work);
 
 	return 0;
 }
@@ -1539,15 +1540,10 @@ static void qcom_slim_ngd_up_worker(struct work_struct *work)
 
 	ctrl = container_of(work, struct qcom_slim_ngd_ctrl, ngd_up_work);
 
-	/* Make sure qmi service is up before continuing */
-	if (!wait_for_completion_interruptible_timeout(&ctrl->qmi_up,
-						       msecs_to_jiffies(MSEC_PER_SEC))) {
-		dev_err(ctrl->dev, "QMI wait timeout\n");
-		return;
-	}
-
 	mutex_lock(&ctrl->ssr_lock);
-	qcom_slim_ngd_enable(ctrl, true);
+	/* Scheduled again once the QMI service is up */
+	if (completion_done(&ctrl->qmi_up) && !ctrl->qmi.handle)
+		qcom_slim_ngd_enable(ctrl, true);
 	mutex_unlock(&ctrl->ssr_lock);
 }
 

---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20270101-slimbus-ngd-qmi-wait-f564bc60ce36

Best regards,
--  
With best wishes
Dmitry

