Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319092;
	b=1MIazJjY+ec9BpaCQzxIDJ8Z0p+nP1K7gzgeXPFRt3ftkNVu9oNwG3sLSbR8q66cyUku
	 O6GvYBAc5AHrELtVu973GPAbFLRJVzVQ0UFUuez6poS9T8HOkYoLV0ShI98TsRPOBFdw1
	 rJTPcjWBTHM3ZuRLyk1r7+VNS5BXdb9eKG2/4VzZXT20Bjza89Am2TewaDLvyHRyOkLJn
	 PF+ODG7KIUWisMRh3d+9Mjk3ZSIPqdio3AwrFOn9vQ0Gofwda2ZhNUsCYuvBveeeqLAgg
	 oF02XyTq6MK3qNZudNPA4ZQZ+vTfBlJXsof8iWnrEO3RbVOqF9d+t5CUby7nKk1Djig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319092;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qljhdCTfnm28pS89IJdtbzPwzheCBbwfujV9lsYLEo8=;
	b=ZCvUFmMcEixczRasc7D96tTXbbUyuKdWJw/a4ffW1I4hAxqkAeK8DRMiR1N4+3mk0FQb
	 Inmh96blhQJ7FiFR6F4gUbO8hTJmiMePNQPCO5JHwqBv5ly8EB2D8U0x75EL/pHCxRSpp
	 QjPzxnMUpADmD2hY2sGoBQRP4q0T9V5b1WYGNSo6/GFk8lL0h9DrVQp6VM3wZu3JPYgi8
	 pdkVhH2pneTmYD4/ZNaj/JYFpWV2ptNqrwvBdNbhtcilJLt7tROcxQT9SkNycXuU1U7ZN
	 FWqWsQ298IwlUF3T0R3TdDEr8e/J0BBbUFuXN8mVxfzFvAXF5Os1l5yDgZ3fAnK0ozA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZYMeSfce;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a2mEq2hK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A641606A33C
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:18:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A641606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZYMeSfce;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a2mEq2hK
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GKap3215674
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:18:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=qljhdCTfnm28pS89IJdtbz
	PwzheCBbwfujV9lsYLEo8=; b=ZYMeSfce1/W+NnqNr+1fHKYh+p9XHIuDQJ3GmQ
	Cot60Ac2YbBxU9OiHgtGe9/RWwgHp6+V+nKeOvl4YQXsbwvh3HxMHVuDQDoo2iIC
	K6lv84n89TkXqZ1sFZlzBQ5N8EIGqT0kZ13MlOQV/TuskLJsrqOzdbn29RRfIwMb
	e/GPQXd/r9jsRCXB85p3S6xQvKJxLxTuaXn/9ALHymbgHvgfaPS5RjgzD2zhi8sj
	EQiFsb6yAlsTBszEx5s2GJg1TcTT83jPKNZK6EtsGiWJjbfyGz0jFNIA7KnpPio6
	akCYL6Mo1/XdZaylIiJakkreGcUBpB/A/O5lh8gRmSuxCmqw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gsvk3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:18:10 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e0d2faaaccso430648b3a.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 23:18:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797319090; x=1797923890; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qljhdCTfnm28pS89IJdtbzPwzheCBbwfujV9lsYLEo8=;
        b=a2mEq2hKF80an4gCzWgqF1fXEoSSAEtYgNnwzSo5vL8uxMujfHLQ0dYuwfbi2myqXu
         Y/MBF1rh6U7lNi47lm+ijop4vRnPDUB/vFsl6/11OZzkzUKCbovCfbyh3cX+BL4tyJ8k
         ZApq0IhEtge6/NQS/wCQJvhsna0UTvLWdYAgI/7SvbmGFpAosIDoNAboyebvR6rLbl3w
         jpDsqHo+m6clK6wDn2PoyRGNI41pnjwvePPB/2LK64S11IUk7ZCsjIwBXxXcqNFn9kbv
         kEEt8p9mHA4yXApQWpNnCgkF92+b8WDfxqJcYMl9B4577tgKuvh2ljTCGzgoY6PLclPO
         iypw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797319090; x=1797923890;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qljhdCTfnm28pS89IJdtbzPwzheCBbwfujV9lsYLEo8=;
        b=dQykKPO8iSPAZLBSUBoEpIm5VjVuvoHcDqUMN1MVOAuFyvL80Ub+T7xqDz+nitVCpz
         rdfryCUx+XaNq+ZclofwlTxbu6tszjId6kmwz3OidGuuPsBmxZHfQ9OdZ8nvEwe+jXpM
         SSWYckOaGF2qoDx+F247SGUu1XoUVN2b3L2jBrOKYXoltemydDzYv+ck/3enoInNLVlM
         FdGEUXiFwcYwJHldu566i2Ap3UA6x33OHJL4Y+9Qns/ar3HDFXbmYE9Gil78OgjS93y4
         w9dqkXoZFFq7qlEggKd+ojBb3XJMi7Ukfcxh27rmPJSn8TeMQQEBxjRvCZe/rbzPrihR
         wJeA==
X-Forwarded-Encrypted: i=1; AL+hErHzf/lXn69SJEd5z+mBqa4XpLL/+P7H/8U1Vp8cDOelJT/v5XT4OFSZ+gekL5+VcyuOS1XTwIKPLyazoKYb@vger.kernel.org
X-Gm-Message-State: AB4q+uF+IhtL4IShPoVnDacp9fcRuxtSuSkjSmSsKK6gL2r5SU8CwtXl
	H19a3SXAkUWYdwFKGMEuX5Iez3qvAOptL/DF3v1VnN4e0Jcvht/J9pSmCnKU9oY9RnblCHmMFgA
	VD0DL/OQjjtLxQ02aq3zUVLsjhJ24A1yweHZol2YQzwSbl4XUzUUevQvK6paLBvU6dTTk
X-Gm-Gg: AZFdTZcamAp5MA3McabihWFSkNA2MPD4WIxtIVqMriIYkEZMyr7qCTd5zLWCLtJzYYN
	bL71jeNCXUiN26fJJgHfzveW/3tRxVqeGGemuGycJUNCgIk6H/cSMTXfXCpEiEM9zAjDf03G9rj
	ToKpV752TmiXPhBWUgsJpe9wsm4GjJcI0H2eGdNWnKQl5WJi1WLNtMR67Uo48NYGBHp1/aYo0TO
	5iF0NuPJiGamEnvwOuqYYXdkI+wGk5zAunV6szzyaxRCljuwq5IECC9K0DuRs2SjMjI0bb+33k6
	ww8yaHhhT+/OArArJ21UTTitZH+XM1BMrCOK1GwLlqPn888Sg21BqQHMOrg+K7hITJi7J7TWWfj
	sAHJp3lyRaVN9nD1IeMUSKAupzKZ1v80dJmlWKlfhcAbwG7Djph5ea3vxV//JBTWh+x4WL9Wq6F
	DtuogQFyqT0Q==
X-Received: by 2002:a05:6a00:35c4:b0:8e1:af82:d3c4 with SMTP id d2e1a72fcca58-8e9ea1de553mr6313745b3a.21.1797319089969;
        Mon, 14 Dec 2026 23:18:09 -0800 (PST)
X-Received: by 2002:a05:6a00:35c4:b0:8e1:af82:d3c4 with SMTP id d2e1a72fcca58-8e9ea1de553mr6313729b3a.21.1797319089449;
        Mon, 14 Dec 2026 23:18:09 -0800 (PST)
Received: from hu-vnama-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef799f81a4sm1010765b3a.25.2026.12.14.23.18.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:18:09 -0800 (PST)
From: naidu nama <naidu.nama@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
        airlied@gmail.com, simona@ffwll.ch
Cc: naidu nama <naidu.nama@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, quic_riteshk@quicinc.com,
        quic_vproddut@quicinc.com, quic_mkuntuma@quicinc.com,
        mahadevan.p@oss.qualcomm.com, saurabh.anand@oss.qualcomm.com,
        yongxing.mou@oss.qualcomm.com
Subject: [PATCH v2] drm/msm/dp: Skip external DP detection when PHY is off
Date: Tue, 15 Dec 2026 12:47:52 +0530
Message-ID: <20261215071759.2700657-1-naidu.nama@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAyOCBTYWx0ZWRfX/3rxg9reQDus
 rUVKttIOd/ChzAD9oozAXAZGqeJ9ytmrn53uVIXFGW8JkZQCMUqeRaPT2JHoDKqOyqQN3OqIdnN
 YRUcZBB34dVNrN5l7i6Owv+BdAJwEKU=
X-Proofpoint-ORIG-GUID: AkjNURCLyW7GYReKhGZ3xQGrZXVK3O2b
X-Proofpoint-GUID: AkjNURCLyW7GYReKhGZ3xQGrZXVK3O2b
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAyOCBTYWx0ZWRfX93wVZHnp35uj
 WqixIHq70FIQKLLSzb+pxBCzVeUOiGfWHIgH0mRRCCPDyDEhgRDf6YdNS9HRJuPh+KHSp5a1TmJ
 UsfowUKGHARUTjajQHgJUZysqUzYvmA14XjrZ+/LwxDZ5PohRuYqlnIJorOcYXqGo6cZJmZczsf
 9r/LgSRua8+wZLcQISNCh2kjJAhME/dCyoUFrpe5LmnEgncDpksyLgEa6amuxUf7D+GvY2DsqIu
 15iRmrlo2OF1/4ox62fXJyqkpNO1/YkD04hDHnNJ8OXGP1Z1CYZDx68Aj9bDGRt7yMfrXsBJqb5
 yn+e83QH8lgzZCn4tKKF0Teii5hGAHScm+oyumAnMCbpXChtVIbdEb2s4tNSE9Rq4rCewS4R1/5
 vUvWJ//y9NJUyQrG81CBpiOZgYHeHcWHNpDgMAqdiSrqGepyS6fc9foeMVh4cgMQLkxiWYTBUEF
 kYCkHWjyVYwu44a5NBA==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b20e9b2 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=3dK6nm-C9oRDsrl9up8A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150028

A connected external DP sink can assert IRQ_HPD while the host DP PHY is
powered down, including during a resolution switch, suspend/resume, or
Type-C alt-mode transition. DRM may invoke the bridge detect callback
while the link is being reconfigured.

The normal detect path runtime-resumes the DP controller and probes the
sink over AUX. If the DP PHY and its AUX path are not initialized, the
controller may wait for an AUX completion that never arrives. Each
transaction is retried, potentially taking around 16 seconds to time
out. Because HPD processing performs this AUX work synchronously, the
timeout holds up display recovery and can delay the eDP panel from
lighting up.

For external DP, check the PHY state before entering the runtime-PM and
AUX probe path. When the PHY is off, return the cached plugged status
instead. This avoids AUX access before the PHY is ready; normal link
preparation can initialize the PHY before communicating with the sink.

Signed-off-by: naidu nama <naidu.nama@oss.qualcomm.com>
---
Changes in v2:
- Updated the commit message
- Addressed the sashiko review comments
- If the external DP PHY is not initialized, detection returns the cached plugged status immediately.
- It therefore avoids runtime-resuming the controller or attempting AUX/DPCD reads while the PHY’s AUX path may be unavailable.
- Link to v1: https://lore.kernel.org/all/1a0b5d95-3d48-43b7-a0be-2f7522ea839f@oss.qualcomm.com/

 drivers/gpu/drm/msm/dp/dp_display.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index c0c150e2c575..736691ed64e3 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -515,6 +515,14 @@ static int msm_dp_irq_hpd_handle(struct msm_dp_display_private *dp)
 			dp->msm_dp_display.connector_type,
 			dp->link->sink_count);
 
+	/* IRQ_HPD handling accesses the sink over AUX; require an active PHY. */
+	if (!dp->phy_initialized) {
+		drm_dbg_dp(dp->drm_dev,
+			"skip IRQ_HPD: plugged=%d phy_initialized=%d\n",
+			dp->plugged, dp->phy_initialized);
+		return 0;
+	}
+
 	/* check for any test request issued by sink */
 	rc = msm_dp_link_process_request(dp->link);
 	if (!rc) {
@@ -912,6 +920,16 @@ enum drm_connector_status msm_dp_bridge_detect(struct drm_bridge *bridge,
 	priv = container_of(dp, struct msm_dp_display_private, msm_dp_display);
 
 	guard(mutex)(&priv->plugged_lock);
+
+	if (!dp->is_edp && !priv->phy_initialized) {
+		status = priv->plugged ? connector_status_connected :
+					connector_status_disconnected;
+		drm_dbg_dp(dp->drm_dev,
+			"detect skipped: external DP PHY is off, plugged=%d\n",
+			priv->plugged);
+		return status;
+	}
+
 	ret = pm_runtime_resume_and_get(&dp->pdev->dev);
 	if (ret) {
 		DRM_ERROR("failed to pm_runtime_resume\n");
-- 
2.43.0

