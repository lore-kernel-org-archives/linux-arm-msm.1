Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465891;
	b=CiF4t6Jybc2B7lfF8YZ9pzif4Joj8n1L7yuhfntZKruYYIjyXnNxdO8xvlzLBrSXsW6L
	 eol3S0srblqZbvfysANuAJ+2vovQL7nGxwtdhahWQZu2fbu32sa1RbQxeASMbEElz/G6C
	 PJC7C7VW6KPpE4pCQ07tmGXoY2QuAL7BfdRoIKIQUXyBZkekwV9NDvhTDuAO3TYKroKIz
	 j6IW56MiBNLTJpRcucJ/VFR0p8g9CXB6VOBTeJ2z2+FydiFj5o2JXF6Ey52PtCKxcX9ax
	 1SB5ccSvmw1Utm2axbJLp8enMM3fX1n40K07X8qZ4+PSVjIVEUZuILm/6iIlm7VDAQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465891;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CVOuhftW0AA/TduiglwbNqmKPNtn8Ky7JWBsLFd1wAM=;
	b=TmvFDFX5Rgm45wIv2yBDl0meGLkzQ81+kzR+VsA6zcTe3ruBYgPsmXoLD/5EvmrkoJ+G
	 RMp4rZ/pY+yhE2Y60Dj3FZqCWBY8IYktGllfU9XZAognoHfOOxSeBcoPrTb29mJCTCnRY
	 fTD0+K8pRMA3kYbDFCIkWPWb0dFrdcJ1J8mrJw82uEkhcrSVQAAT9pM/hqNPoJ0sfLUea
	 CXKw/CwndICjB5mfjo05o4Atyden20zUMaGdAMqNkO/TcvVSHoR5RwTZFnaOpoMQUYzsM
	 +9bBKipw7B+7aKiApfWMfZxhbDVrPKE+BuL8ERZPvHSOhRxeX3sTPP/fMuaw/HJWcdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aXGtxnYZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DKWv6UeO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C449606A685
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 13:51:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C449606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aXGtxnYZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DKWv6UeO
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSBpRxO1100928
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 13:51:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=CVOuhftW0AA
	/TduiglwbNqmKPNtn8Ky7JWBsLFd1wAM=; b=aXGtxnYZyP8KwoKXkERHwCKnMC/
	E5BEHYgo0z4rODmx6n9CfCUD/KrvzcgiSNbM4kRWNKH4m9XZEQIBBfGW4jXWjPNF
	b0mBsa44oiMFmnCMZOe+wDpy5eQ577IO1x2pj1eEmSBEGhMLFoUnf1wdEHV3T+Oj
	VVHvGwzsQcpRnqH6f/JQMIYuUQmH477MM4K2XcnLoxe0Vcjcq3b4SHHLArs3pKOI
	C51SR6rPvDgHPRWR9cC90KW034WX4uyYf6vEoH+PRASbSdzC3xKSxK6Ew+Eyf+vZ
	C/FjxDxv/B1g9Ln9V0+jwghFGQ/3KLLWKZt4gFoYakUL0D9RTNQXcvW4A9g==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6rjw8vr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 13:51:30 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b59530b9beso5057522a91.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 05:51:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798465890; x=1799070690; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CVOuhftW0AA/TduiglwbNqmKPNtn8Ky7JWBsLFd1wAM=;
        b=DKWv6UeOkKokyR5EpMA/EKIHUvYs1RUosOyxMSDNoaSKpQGhPebkBXPD6HPM9AlGzi
         tr1uzwq/SNlNEzyBjvx/ElWF420dF9KOmxfk29/VQCEuPH4ElUffGybqYrphBREJevla
         6RlWnQcW0RWblhXYT2mbfhuoGQbJGfW7KdAVMTqfYLu5Q0suZEgjoya/qShVNIpN0OiX
         TRtBC7e7zg7QT+f1UaoViFoyFqHFHEJ1MgCnwcIty37IreCK0TUMzAOcgnwK6pSWeOmr
         imh4oBQtnt0wSjkeWWxy3uRp2IU7Iu3SCYZNzUegIUAcmob6dgCpUUjVFOA3lwVfZlXo
         7nlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798465890; x=1799070690;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CVOuhftW0AA/TduiglwbNqmKPNtn8Ky7JWBsLFd1wAM=;
        b=MvMnKmcjoiKgtL+h1hFf0tiXohYPCpTsaSyAV5WGPkYdBGZWXu6fPvP5aDnFxXNHP5
         y0K10loFnEOjmmDx+TYB+zr7WbTudKNCBw9BkJbLcA9wQHxyLqZcmZ+sjzoVEtUtyY/+
         5z15kxYIilNaJfQhJCne96bYL8m/Qn+3ntATiI5dLLiCr97MOtIDB5SUIvdSLF/jmLMT
         zDHNF0DBPkJtrDe39vV2znSzfQU8DzqL4aCJyjd0j3zMa+gBJ6h/ME9ycZR71T+ISL48
         aBpBenc1PQWsS2zoqrTqmvvMqROB2wF+i5Nu2eiGvCnrxFZSBnMtCwrvp8kAO1ruMMHc
         +35w==
X-Forwarded-Encrypted: i=1; AL+hErHDy5yFGOKgE0pYMWxrpLleIXgcTyQsIME+I+LQhqJKUCYHIYLrcJ68bles1VUSlju/Mv5u6Y0JbWOODYoB@vger.kernel.org
X-Gm-Message-State: AB4q+uGVsq7i19VKxg1Nl5X6gm3hn/0oAm2F7ttM2PxSVIW01JXWen54
	CTyQueWrfB5JjhJzBdn8xLMcARrOn2cUtagPYW7M9rO1dNDLl8FYxwQNNgZ8ZtNCx1zR/cDPlsC
	r2LmXufZ59zruFsIwW938h2/yf1VUv4s/3zGeg3T62mbVJ7ue7VaakHr/IEl0B0WZujx5
X-Gm-Gg: AZFdTZezr/GO43Us7Dz6hSv6QJrdcBA+kyD+8+4/qPMTyWd6PQkRWYW1oWzaXuPMNZt
	mRtAJNiBbfo2maG1K1UpNMSpqgEOv2GyZQuPdK47acn9wGeEDY06vMDb5uHmTbdrhnE/dEKR9yh
	EIE+hog/DWg+/VQNQ99aFL3OdXhGQteDp6IpM0beyzHRSJ38J2vHl/CzTDkcab+gX8Czt8qgl0S
	tBCVakT9DfN+UahCKM7xEok8miAWDwqILZm1KFsHyp931hFPj13v/0GfxEQJFEp8Nh5747adEGK
	4pXixqH6i8vQllUvGW/wHjleFrBPw20YXbqRtObdGlU4bCf05J8fzXpu+9uVX94c8DWYr/GM3j9
	tWEWst2Fck6v3yB6tqcsWR8vBLCNURZ/0WDwwrbGvMvOjnpy3t4+JH8ulvvvFZONjJ/wTdoHaPf
	lgidPcGwFGHNmUyz8=
X-Received: by 2002:a17:90b:3b8e:b0:3b8:ade8:7e33 with SMTP id 98e67ed59e1d1-3bbbb48d154mr16030999a91.26.1798465889643;
        Mon, 28 Dec 2026 05:51:29 -0800 (PST)
X-Received: by 2002:a17:90b:3b8e:b0:3b8:ade8:7e33 with SMTP id 98e67ed59e1d1-3bbbb48d154mr16030971a91.26.1798465889118;
        Mon, 28 Dec 2026 05:51:29 -0800 (PST)
Received: from hu-faisalh-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc919094a3sm5919130a91.2.2026.12.28.05.51.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:51:28 -0800 (PST)
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
To: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        krishna.kurapati@oss.qualcomm.com, peter.chen@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com, robh@kernel.org,
        conor+dt@kernel.org, krzk+dt@kernel.org, p.zabel@pengutronix.de,
        wesley.cheng@oss.qualcomm.com
Subject: [PATCH v7 1/6] usb: dwc3: qcom: Keep wakeup IRQ enable/disable balanced on failed resume
Date: Mon, 28 Dec 2026 19:21:10 +0530
Message-Id: <20261228135115.2721732-2-faisal.hassan@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
References: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA1NCBTYWx0ZWRfX6cFjXP5Okn1k
 ZEmyqri8kzjfPWYL1yLBov+xw+lnxus17BPq5QF7Ki19BxrFfGA0LdLwSzrhqJHRhoBOFLzk0FN
 RJqp5u0ALYS0yxFQsnpfuTVS/qXbMQk=
X-Proofpoint-ORIG-GUID: ppMV9XNffVHeFW14CReFCRkkgp8A0kCI
X-Proofpoint-GUID: ppMV9XNffVHeFW14CReFCRkkgp8A0kCI
X-Authority-Analysis: v=2.4 cv=DYGCOftW c=1 sm=1 tr=0 ts=6b326962 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=zjLylsKXzqFT3lpEvI8A:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA1NCBTYWx0ZWRfX0zT7SJr3Wfsm
 Xo2OVEhVSiQ5c81lQm3MygdCiGt8Ma9otuVCy0gKCxkTNuXktWnZCB1Y1yUfdnwFTdKFnAGUCvI
 vxffwP+WgSMGE4huJet3UFZYOUCotdsymjoVUB5ZwpZHA/C/pxVzB96xv+i28JWJrKnuuJ5SDAR
 4iu/tJxI5QE9uE0CVfG0yRJtpzFkOrf6+HuPLMh7X4ryawCrk6hRXq/66Ip4OgccQ6IvjO7SjhT
 NITMgCYA6l3hJR4RmjPBd+pU5KMoCPVTMvKsnjSEBycU/TRjuPchjsj53Q+VJmM2SOfJW8QFPBe
 7LqOIGWhXIFYD9vck43pxm6+JBvJhVNYNQx392OxBK8Dx+Zv+xCVBBuLxuTjdAG63qCYwdV7pr0
 k2nM9hKpceKVoEWIfG0PgXUMnt4aQThBWXEt0D+3qbOW2ouxy3QqquUispjHeShn7ilG2GOb3C6
 TyIba+C/XJ4fokcdH8A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280054

dwc3_qcom_resume() disables the wakeup interrupts before enabling the
clocks. If clk_bulk_prepare_enable() fails, it returns with them
disabled. The next suspend returns early on is_suspended without
re-enabling them, and the next resume disables them again, so every
failed resume leaves the disable depth one level deeper and host-mode
wakeup is lost for good.

Re-enabling them on the error path is not safe either: the
level-triggered ss_phy interrupt can stay asserted, and the handler
can't make progress while the controller is not resumed, so it would
fire continuously.

Track whether the wakeup interrupts are armed and make enabling and
disabling them idempotent. A failed resume now leaves them disarmed and
balanced. They stay disarmed until a later resume succeeds, after which
the next suspend arms them again.

Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
Reviewed-by: Peter Chen <peter.chen@oss.qualcomm.com>
Reviewed-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
---
 drivers/usb/dwc3/dwc3-qcom.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
index d9f7bfcdc0cd..d17bdb218c97 100644
--- a/drivers/usb/dwc3/dwc3-qcom.c
+++ b/drivers/usb/dwc3/dwc3-qcom.c
@@ -83,6 +83,7 @@ struct dwc3_qcom {
 	enum usb_dr_mode	mode;
 	bool			is_suspended;
 	bool			pm_suspended;
+	bool			wakeup_irqs_armed;
 	struct icc_path		*icc_path_ddr;
 	struct icc_path		*icc_path_apps;
 
@@ -345,16 +346,26 @@ static void dwc3_qcom_disable_interrupts(struct dwc3_qcom *qcom)
 {
 	int i;
 
+	if (!qcom->wakeup_irqs_armed)
+		return;
+
 	for (i = 0; i < qcom->num_ports; i++)
 		dwc3_qcom_disable_port_interrupts(qcom, i);
+
+	qcom->wakeup_irqs_armed = false;
 }
 
 static void dwc3_qcom_enable_interrupts(struct dwc3_qcom *qcom)
 {
 	int i;
 
+	if (qcom->wakeup_irqs_armed)
+		return;
+
 	for (i = 0; i < qcom->num_ports; i++)
 		dwc3_qcom_enable_port_interrupts(qcom, i);
+
+	qcom->wakeup_irqs_armed = true;
 }
 
 /*
@@ -426,6 +437,11 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, pm_message_t msg)
 	if (!qcom->is_suspended)
 		return 0;
 
+	/*
+	 * If a later step fails, the wakeup interrupts stay disarmed, as a
+	 * level-triggered wakeup line could otherwise keep firing while the
+	 * controller can't be resumed.
+	 */
 	if (dwc3_qcom_is_host(qcom) && wakeup)
 		dwc3_qcom_disable_interrupts(qcom);
 
-- 
2.34.1

