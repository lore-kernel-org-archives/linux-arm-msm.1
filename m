Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728065;
	b=HHkD2QbzXF6jojXiqSGcl/9WwQAK/UYSkiMpTqgTsHIPZyw8rye81wjl15moDxH/J7D8
	 ZKSgqKLrt7tM8QmuJZdbPz8yFJftO6zMAxklWfqaJy4g6wNEfdd2fLHNWOxrbO9OKAF96
	 oCiWOaWUe6pekyKD0wvBUkqhmn4oRZuB55WXlfnyLB3Xklt0gE3zWeuEEbJchDv9B6nid
	 tAFIz4lAr72bS9suj9oXX1wJiVXXuiLyQZ4bVaBHGOaoSuBOA8/btFa33dI+zoKi8+qSe
	 1fnNq7j+5CCHUPCodbX+9DrE0i91CpmJCt53Bo03NnhIDGMvld61sPQzX2Z8JNdw4vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728065;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8NEBYoDDydnNIWVOi5QWoaNaOPRZiLjuBxh1Pv5nzs0=;
	b=d9LJNTfVkFTEkXeEPcqN3fkhBFAi++tDwznrwlv5doSGL+cmBD3oQApGkd8pgyVbBsXH
	 yMjWZLN4bsHSbshI1csHO9VhuK0+Ld+F6yPi30MEsdoWcfpYpptmRkrjicNO+zFKKtVF4
	 V2ydGH88wPGz13M+wNs/iS0Jx8bg4SSDe3Nl5oBKP3u8hrcdUdHmQKgFhKxQrlZWPId6j
	 sOtZJiAQvSRYENU3b1bsU8maMFOtrMSSb20jPY7eM67MWgJzQzhARmlltDt5FD5dPw1kT
	 82uhDPy/UxSeWjONtsxUOVUzwr7XKasm3sHjFHVY043YrqknoFUiuyiWTP0yWYIDXvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dmSQI8H5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b02jsA78;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89E04606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 11:07:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89E04606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dmSQI8H5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b02jsA78
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88G3xI226171
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 11:07:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8NEBYoDDydnNIWVOi5QWoaNaOPRZiLjuBxh1Pv5nzs0=; b=dmSQI8H50XaSDwSW
	kEW1uM8E2ZWLsAATuqK7tN5HQA1/vrigB2q6xnaE4LMQsxD8xWkZaVc3oHiYBjuw
	LAp5+sMpVbibYdQeh8NmqYFvr5nj6XM3vym8dbEL6CMRI6f5GCJirCH3ssthBnma
	RsjG3ENYUwrXBzG3rEfIBNgEIwjxXeOuepitk8NcDcDzz1ucIK009BgTxNdrcrH8
	Wx/zW0R+DZSqsZVGwUWCW9ipNE6qKwrNSqDAw9YRZJP4dIgbBYoeUBKR6zgh6mX4
	7V0rFQj49+bQrC1jWU5UT/So7tUNpGRDPhCFVZGR5CK4yWwUvhkOd+4k7iX0nxOj
	J9Kzrg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee7ygk1u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:07:43 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f2005ce21so768754385a.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:07:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728063; x=1797332863; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8NEBYoDDydnNIWVOi5QWoaNaOPRZiLjuBxh1Pv5nzs0=;
        b=b02jsA78tUBtNzS/Cev3A2xLGfN1dMIyuymvRfnoctz2cH0RsBWG6DmRF1BtNva9VR
         TVWKYTY6mV1UYbL+fh8GSk8WQsBlBpYxEh13rm1zvYNgjmt7ek+ifUS3zd9vnhVDK4HB
         ffUR7YRnKnEZmcfvCEX2PehzeYWL1+7iFWaTY5tHjFXr7PMMCPcRbFCj1d2jdxDWP2gt
         NN4SKZ/kfptAuP30CKDQolPNZ23iprmCJP6WB8Gmh3uQtx9MZMfLecd8t5gE8YD3yjDn
         lF4N3zlJHvHi9J1LBGf0nxlt7+e1lvEztSAijPXvEQD7Jr2lbEtwfMM3zXauZZ8nZxiG
         ndUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728063; x=1797332863;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8NEBYoDDydnNIWVOi5QWoaNaOPRZiLjuBxh1Pv5nzs0=;
        b=dZF+Q/jhosmctxDQJQ3slFpUdVMhuqpdmuzx1U/D+c4wgXBkBahfJOHJqK2UZpOMTx
         6YTr8VvnzIhRzlM5NCDn15uZoN69476xnBGnWyGYx5HLFAQD2LhOOxZiqLCrxWHzv2B0
         BQUHEaF/drfwHSCydEddk+yDX/WovnqtF+IpTb7exURrubr6pyHbOkTO8VBF7kiOt3zO
         fZ0yul5CZtTzW+adANo8DPvwD3+H0jmRh+797cgqjTbuSL1c4EBve994yQdKzMmIqUz2
         mq9GQjDOlPaj/nMqz95iaNUCCi53PQHh9T0hOII+b0T6DuauyGdu41q1CQruHF2g0M5y
         4PiQ==
X-Gm-Message-State: APuU4Z8C1yWnRcnxwFWT7ACu2yVD2KzJ62o5StR9y4BlvS98PFP5CFZL
	BlsZrmNXOYxsfRisO0jHkIbJ1ZrohYf70Jt4enD8GMFbXAYNyF4AVQCDENjNjUSWwhDJQLEDM8z
	z7MsT07uiMX4VBw70zGVi517oUeUZc9pknc9mJ2yyDgvBWkdMBLQezyHVYiUvpg8bErwb
X-Gm-Gg: AZFdTZdbfNrpoN+UwPq5IITEEcb0+hzlWkGbUE6X5KdhOb0asqD1uMGZVw89hKrURTI
	3lcwMY5tWPSOcLimkFXdOILQHWyyVJyWisvAQt9KfUo+Tnnf/frRJFayggDTG5ZKYzjAk5yb4St
	gEgzepAfGU//mf2XK/MssSvYSEQ1LhQFzZm6sNlqAgGLM2BcXcO8C5gxE13I2mhRvzsOeQ+/VHh
	ajsaX7LxqpvIZDjPTIxfrkcp1/cNP63hb0dd/g0p7gz5ZUhSUwVq2DdxcvBWP8kp2gC7JG5B/YU
	q6DSpbo6FhCMrSWjzw+anIzDhrLDW6teP4V1MjtjZm4fq+V6vIcl8SJIgTxd4bbiz4not4q5GCU
	9uJ3lyJN1x87B9QL0lhSGGJcy1HuCAowC6l9Xgiwmt+itoPpuPgKVpD7OPh8l0myaOUL5+6u8MB
	DZn+PZDvVB8Pmtlb0pM4LfGuDfMeNbzWCHQWON
X-Received: by 2002:a05:620a:458d:b0:949:6193:acd0 with SMTP id af79cd13be357-94a82f12e31mr2011117285a.81.1796728062826;
        Tue, 08 Dec 2026 03:07:42 -0800 (PST)
X-Received: by 2002:a05:620a:458d:b0:949:6193:acd0 with SMTP id af79cd13be357-94a82f12e31mr2011114485a.81.1796728062398;
        Tue, 08 Dec 2026 03:07:42 -0800 (PST)
Received: from yongmou2.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f47c80esm1157761685a.12.2026.12.08.03.07.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:07:42 -0800 (PST)
From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:05:47 +0800
Subject: [PATCH v10 23/31] drm/msm/dp: mark the SST bridge disconnected
 when mst is active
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
Message-Id: <20261208-msm-dp-mst-v10-23-22c4606f51ac@oss.qualcomm.com>
References: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
In-Reply-To: <20261208-msm-dp-mst-v10-0-22c4606f51ac@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jessica Zhang <jesszhan0024@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
        Abhinav Kumar <quic_abhinavk@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796727933; l=1111;
 i=yongxing.mou@oss.qualcomm.com; s=20250910; h=from:subject:message-id;
 bh=qqcOApmztugBxvVAeVnInPaZAko1cG+ANAr0DWi3F1A=;
 b=GiEdtZHYdEW4rnaidoIrP5SUiz7LdrfCxJGePucVy9mCMi+gvgV5O8pPS/W0UuHJffh6zBRJe
 HZpkyCumnqECWoxfPnOzUnZDqytCqdnKi37fODNUp+YUA84yW/3hIyQ
X-Developer-Key: i=yongxing.mou@oss.qualcomm.com; a=ed25519;
 pk=rAy5J1eP+V7OXqH5FJ7ngMCtUrnHhut30ZTldOj52UM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfXwAXyIpaI7idT
 zldR1x+gkeXkXPWJdT0tIb0YX19FqAF76o5QEXmOR0EcLWSvKYMVdJKqt5kUfMpdpvJs8GwCCw9
 X5omPfVdQ/83cXbAI2KWbYheQL3VvwSLcpNHIHECdP3hxBlspbV/PO4mybOaptuyP7yiSF1XG60
 JrE58AT7lFSbreTKKg0OJA+3puShuSYji485yytYWtSHXsrPY9wDFUzHrK/4eU+zwOPdy9OJe/N
 sG8B0WF2PtfezfgSneJ4J2+dimUzOj/ybO8Rzw/aSxJDkpM4Aky8dqaiCgJJEY25hCmkoOeCf6o
 IRmUKYyapeFpE+7hbTo9r8rPRdDgTlHfOlCCgTc/utx7U+d2kEuVgaD9Y9+RQP8kOJvxpHDNVWY
 eCQ8vHyk1mvx4ZA7fzrymBAx6AObTEdsfAldmkw/gQOi+yWL0ZLRefpDNuiN6jTb4yBAAVb1bmx
 MY0xaedXMPNnTLoc01A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX1UHR1lf5S2n/
 ZcJcadZEn+TfTudM6or/PyRnwlyuvs3DE9DJ873Y6ImhOCFJkSuEjvOAZ+VmXVkpExHs7F2Mgne
 STWy6c88gulX90HYLRnnK0dqMpjmZoQ=
X-Proofpoint-GUID: ZRZBEbYrdOIjuybXsz5DKfD58Frfvkbm
X-Proofpoint-ORIG-GUID: ZRZBEbYrdOIjuybXsz5DKfD58Frfvkbm
X-Authority-Analysis: v=2.4 cv=OdcNnRTY c=1 sm=1 tr=0 ts=6b17e4ff cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=ao9NmXljvuVdf-BuN7wA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 malwarescore=0 priorityscore=1501 suspectscore=0
 adultscore=0 spamscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

From: Abhinav Kumar <quic_abhinavk@quicinc.com>

The bridge detect function is only applicable for SST. In MST mode,
connector detection is handled by MST bridges. Skip detection for the
SST bridge when MST is active, matching the behavior of other DP MST
implementations.

Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index bed5005e0ff7..7357f20ada69 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -977,7 +977,11 @@ enum drm_connector_status msm_dp_bridge_detect(struct drm_bridge *bridge,
 
 	priv = container_of(dp, struct msm_dp_display_private, msm_dp_display);
 
+	if (dp->mst_active)
+		return status;
+
 	guard(mutex)(&priv->plugged_lock);
+
 	ret = pm_runtime_resume_and_get(&dp->pdev->dev);
 	if (ret) {
 		DRM_ERROR("failed to pm_runtime_resume\n");

-- 
2.43.0

