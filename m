Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796276501;
	b=eIo4fYF8FgmG1c+IGsn9PXvrG0Xo+FHEnsAmHqpeNCMSRCRWVo4+chyJP7bzAOL7Glyy
	 Yr6Yke8O7X8CRtscEGS2e2azcVGCzTcZKymTlnLS5YO71y0Q322KXk3yUG/HgRaqGj3s7
	 sVcwx0/ZpSzB6G+d1lpTx6uMu6RuLs5DeFUEUx6oklGq5s/U3NZGAsM4ZDOT/+OhdHw7C
	 DuXLZAJX/DC8qR2jnlRCALcDvBPxwmU9FRGvh5i/aAcU8oEqTSlj8TwYSQrcXNJWn4ZdO
	 sNAhDmfLp4RE/UJluPt4RFeZuRQL45Q/8DOUGmy2MiGPv338tgnNmmcENA5bP26TLOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796276501;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qa+xDDPVIsk8xlZfHKyZMDN9fRLdoqNQ1NVFKaJrFAo=;
	b=z+2bCYyo6bSGGjuIzfWgDKDruCuwHVlkeC+KY7Poe8NQVUuHCgyINIXyGoZwaC5Qq7PV
	 4S/YLQPjRhIfK4ODyPti6k0rL0RokDQeCJ36Mf9LOzff08tu1uriuNp9T41r/5EzJDelU
	 IsZnhuy9cua2TnG9eDw8Y7fpqgRv2w0WahlyKgdFtLuWLWZph0V0sD/fAPXC136tDqwwC
	 Omg2HDdBCn7fQq/MbR+wsjrEqml9ykyF27GuuKAOJliw8BlxmDuoPeuXre8MQiqqSKm1q
	 XhuzSx0GI7DzJ0EO5KDPyr3xOt3GEO3yBwPILl5DMe+ZFEbWXpaatb6oJh2+YzU4fMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VnWu4roW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K7XYxTSM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3ED8606A32D
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 05:41:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3ED8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VnWu4roW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K7XYxTSM
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B354WTG2611469
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 05:41:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qa+xDDPVIsk8xlZfHKyZMDN9fRLdoqNQ1NVFKaJrFAo=; b=VnWu4roWWMTwQV/Q
	oDl35GkZUyTWhnJ0FZFWQfo0v2LeUGwIDmQvA3V2OzMaSa0hvHZYT1E6FA2bfOzC
	kuAUOjzRpud/dgVrMT665DRQB2SfgcDk45jGb7l6yu9HbmUonRtTnGqicncMm5Tl
	pCEdEGUirbFu7h1xmkjPj7UzkNXBOPzz9kIhS2LFi4W3tbS28r38luFiA31VDAFZ
	cJ0v7azrjWDN1aua6RGT5jAHIUL+FbwdMXXbjwo+ZnJe+wenM7m4LD+GQDXp6JHC
	jSq7wiTQHmcD0ot8fOx0ZImnXwt93Y0izcPhhjBGUDlYI4XQKC8EfMYvDIVyRLvQ
	B8BpQQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y784th-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 05:41:39 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b3fc6a0083so12000013a91.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 21:41:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796276499; x=1796881299; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qa+xDDPVIsk8xlZfHKyZMDN9fRLdoqNQ1NVFKaJrFAo=;
        b=K7XYxTSM53G3eI6zNXuqGzfwwOxuaGbypkBnuEZZixYTWiGhr34N9aMnmwCVC1WUlg
         hVOki9TFZjCnKFbeprOfjjkxScVdsqHCB/LTUCJRxJV6TLcSvMQrb3qLvlVXotDyj6SX
         obhyGzKSfAaFzpNJ8/n0QAv0LRT3zNQbRbV5JKE1g9MuUL3iFbaDQc8OjKK/0uufYuHS
         RVN19Vhjj2kXcTOzJN9165ZjbAT+ItQxLkqN2ai7Sp2uX5CEbKLWIESym4MB3PQ7D1R6
         ydw1sm4VFOP0naiiC3k25AYaiv9iYvszueZw0YC5hJIYjbmi7hHa/DEuNLkDJcczpYmm
         xq3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796276499; x=1796881299;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qa+xDDPVIsk8xlZfHKyZMDN9fRLdoqNQ1NVFKaJrFAo=;
        b=RZIBeBsalttam5XItG18K8zb3xFm/Ac4Ta46L/6aS9dZsHCwOqlJDldbMll2oU+Uew
         QJ2DkSgoJOTCsA62gQZSavL+MCLRTVs1mZUHHnn1630a1DvCkVWmbL+6POqlsS1A/LDV
         tJZTVS9LG1N1bIVdcRp8ePAmQpLRC7hrEvTndFVOteGLfc2kLYnahIW6H+htxkv4ScqB
         09tCtNBbCPe0VxSIIafPj/IVOy2OWCJ3afTbsLFlZOmG9pRqGDY2K7sgYDxIr9r4FHF8
         B26v9z0EimQT4hHDg3a0rINHFxWP2N1E3dwWqzZf+RSy6c26RBNhf+5+7XDsqrVmGD++
         mYpQ==
X-Forwarded-Encrypted: i=1; AL+hErE28bjQpte9iT2PaJTYYF+gfBDx5kNtyCwFlsUZY3ARCCJrnp3jDkKslQA1EAo5PurqY5Z+ETkhauq2FMLA@vger.kernel.org
X-Gm-Message-State: APuU4Z89ERodbTs9OsEG3Vb+w3IHhuI2DT8DqfknLrnh2at2shz8EOt3
	n5ZQY9q1zym/W4Hzwg2Lk1k+UJy6ALZiJCK+nuV2gLxlPIJZ0MFsiJc2UX2GbTKmuUKIZ3fPmqW
	HtSCSpVHWxh1gLa4WUWSeI6VAmH3Vx1RusNfrvXomgjQJOY5fidvZvJarXoWZdh53XJPK
X-Gm-Gg: AZFdTZeEjfFmqSrlLnQz0+QfWtRhvG+Uyfl/Pyzm0k532SkNTJQqCxhraP/+fy9qu9h
	Z90v052n/0eetqOvtBgGk/tjq7ss051Wapg01J//ldy3uHNt+w3+8LvyLqd/nherZgMJYiExDTv
	yXZAfcvBvgP3NtgDjn+E1oMqEo+owasD99TLA5jRtvVMYtOgJXCth++ol3jhQbo9QgSRM32GNpl
	PYBrfsM5rguyW4ruhqXtK8xm0ljJhSa7/9BjqJXFPWRYTiCfVUISqfsI20YR0KVUOY7nldNLQAL
	VsXQzsfENyJcyEFyCnV9zaeZENhyRmv1MA4yVM8haDhpCc/04+xpqlLpCbdb4QhhWpGmPyr9PwU
	4MDAH6MDWq974zo8nQkI7u4y/UvS9IY+VHetZ0xFKye9Y6NsyGQp6Ya3wqd5xLkOayOe43hbYao
	tQzpfudw==
X-Received: by 2002:a17:90a:c106:b0:3b5:728d:2d22 with SMTP id 98e67ed59e1d1-3b5728d2f1amr13159559a91.31.1796276498701;
        Wed, 02 Dec 2026 21:41:38 -0800 (PST)
X-Received: by 2002:a17:90a:c106:b0:3b5:728d:2d22 with SMTP id 98e67ed59e1d1-3b5728d2f1amr13159531a91.31.1796276498161;
        Wed, 02 Dec 2026 21:41:38 -0800 (PST)
Received: from hu-ekangupt-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d2cec5sm2448751a91.4.2026.12.02.21.41.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 21:41:37 -0800 (PST)
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 11:11:29 +0530
Subject: [PATCH 1/2] misc: fastrpc: create ADSP duplicate sessions before
 registering devices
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
Message-Id: <20261203-fastrpc-probe-ordering-fix-v1-1-b5e56e5c895f@oss.qualcomm.com>
References: <20261203-fastrpc-probe-ordering-fix-v1-0-b5e56e5c895f@oss.qualcomm.com>
In-Reply-To: <20261203-fastrpc-probe-ordering-fix-v1-0-b5e56e5c895f@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
Cc: Bharath Kumar <quic_bkumar@quicinc.com>,
        Chenna Kesava Raju <quic_chennak@quicinc.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796276490; l=2984;
 i=ekansh.gupta@oss.qualcomm.com; s=20260223; h=from:subject:message-id;
 bh=aI7PVbNXWmTOV7lsf3l6vlZzZQpcKj2D+MlPqCWadEU=;
 b=lRLBSp9v0Quo21niis/R7IOLvdVvqSC5uZWyFgCbjDAZVew0AScvI21tpP8eQ0i3hkRA5Vf+i
 TtWbBEdw7qCC6tAMZkpUXUIuQxDSvD83cvzlrLtouppRZkxFz1Rg9YP
X-Developer-Key: i=ekansh.gupta@oss.qualcomm.com; a=ed25519;
 pk=n0SepARizye+pYjhjg1RA5J+Nq4+IJbyRcBybU+/ERQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyMiBTYWx0ZWRfXwfUFumIHjSai
 UIiSLTSA3T9qmecM9sYG4khQq9cKbZVi3rs2kFeuwfVdblVZBQbeYNdtYY65X7PI0pNK0QDwSAG
 /DW8HH9alCdIQqWGz5Z95xyk5UMukugUV5eNTnhex88jtZC1cUs2NC5mc2qMa+oIbLT3LQwg63v
 kZ3lLhU2yXfJD+/qCJwbi+pl8UutFkzVZPfHjNwaqg8pGXhjPdCAYfcvYzfiGfPl6AwjyH78b8E
 rGOA8jTb0S3jQF8593rz9Nef5l0l7bfYYS6BX/lKB77z6DhaKBA5LQQ8Ign2eTu9Segu3N1gDJp
 Mz2VhMX3sky15ZtQPSSOF5qiRIJOwHH5dhCRPjyk0pOY687akwzYNAW93GxjFgrogZETAoRfr/V
 WEZ+Xw3VABbRa/DXug4gpvG94IU6MoC26PJXm+JrLmRiMT6VH2oLzepas1RcN1HQ1P6PVcjZ+NA
 uCq++ZK8BhRjqAtj3PQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyMiBTYWx0ZWRfX3tAePIj22l+m
 /Axe6kvZAWVyTcMCqt6WdS4KiHY+IcRm4+9tT5vgEYOcnMmwveHpljeRie1LCW9bOdiE9acIG/N
 wVBLowSjmUCq68XrwSPbn8LsCzXbTIU=
X-Proofpoint-ORIG-GUID: uSvR7EVRKvOY3_KnPuZLwlynUSRV3nkW
X-Proofpoint-GUID: uSvR7EVRKvOY3_KnPuZLwlynUSRV3nkW
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b110113 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=neqngfxrCFBh09NJJuwA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030022

fastrpc_rpmsg_probe() appends the ADSP duplicate sessions at the end of
probe, after fastrpc_device_register() has already exposed the device
nodes to userspace. This leaves a window in which:

 - an open() can only be served by the real CB sessions and may fail
   with all sessions in use, which is exactly what the duplicate
   sessions are meant to avoid;

 - the duplicates are memcpy()'d from the last session. If that session
   has already been handed out, the copies are created with used = true.
   fastrpc_session_free() only clears the flag of the session it is
   given, so these copies can never be allocated again.

Create the duplicate sessions right after the CB devices are created
and before any device node is registered, so that the session table is
complete and unused by the time userspace can access it.

While moving the block, drop its local 'flags' declaration, which
shadowed the one already declared at function scope.

Fixes: 112dc91edd51 ("misc: fastrpc: move ADSP duplicate session creation to the driver")
Co-developed-by: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
Signed-off-by: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
Signed-off-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
---
 drivers/misc/fastrpc.c | 31 +++++++++++++++----------------
 1 file changed, 15 insertions(+), 16 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 1dcc8602a380..cb0972722e08 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -2792,6 +2792,21 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 	if (err)
 		goto err_free_data;
 
+	if (data->domain_id == ADSP_DOMAIN_ID && data->sesscount > 0) {
+		struct fastrpc_session_ctx *last_sess;
+		struct fastrpc_session_ctx *dup_sess;
+
+		spin_lock_irqsave(&data->lock, flags);
+		last_sess = &data->session[data->sesscount - 1];
+		for (i = 0; i < FASTRPC_DUP_SESSIONS; i++) {
+			if (data->sesscount >= FASTRPC_MAX_SESSIONS)
+				break;
+			dup_sess = &data->session[data->sesscount++];
+			memcpy(dup_sess, last_sess, sizeof(*dup_sess));
+		}
+		spin_unlock_irqrestore(&data->lock, flags);
+	}
+
 	switch (domain_id) {
 	case ADSP_DOMAIN_ID:
 	case MDSP_DOMAIN_ID:
@@ -2819,22 +2834,6 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 		goto err_depopulate;
 	}
 
-	if (data->domain_id == ADSP_DOMAIN_ID && data->sesscount > 0) {
-		struct fastrpc_session_ctx *last_sess;
-		struct fastrpc_session_ctx *dup_sess;
-		unsigned long flags;
-
-		spin_lock_irqsave(&data->lock, flags);
-		last_sess = &data->session[data->sesscount - 1];
-		for (i = 0; i < FASTRPC_DUP_SESSIONS; i++) {
-			if (data->sesscount >= FASTRPC_MAX_SESSIONS)
-				break;
-			dup_sess = &data->session[data->sesscount++];
-			memcpy(dup_sess, last_sess, sizeof(*dup_sess));
-		}
-		spin_unlock_irqrestore(&data->lock, flags);
-	}
-
 	return 0;
 
 err_deregister_fdev:

-- 
2.34.1

