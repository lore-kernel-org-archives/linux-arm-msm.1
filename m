Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798442258;
	b=iC00noISZ5HH3liBYBvP768mVa6nlr2N3GqQkRC2U3U+9IZiHIHcNd8GU2lut8yhrxvP
	 kE16KfQkGopP8eHM4GKLhnocp4764RqxLr4/bn/cDGihTvgPhie6FennKzpzaX4+zHLDI
	 VtTtIqJ5nNoqiQW31VR1wck0thRWad3cSiriNb2PzZ7AI6BaOMsuED+IjsRRbfkdX3uIt
	 wPaDBNUCNhK8eeJ07+HhpWX7mSzE67kYa2f00/A6rNauyRAG7xtNoiyPx76Ffhd9C9eK+
	 xQnhvPESR68OHV6HeIZWFspeS3sSn0o+915KK8IQF6us4vSXUiQkLlG07NwHSWiRBdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798442258;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gJFarSC+ZNf8GIFT3B5qkX8yfzyuOm+LNJDbOaXzxXc=;
	b=qHeafWJ24wxc9lq2eWA3Nyt+k/XSgDz2eMnVjhUQL9euUMgo8b8qP4QFO76kN1sEp0lU
	 Zo3fQIKD5MmHru/qNQqj6WGUdPP+mo9rMquH4f9r4Yo+ywdtkpbcLAyz8+/Pg6Nm7V/0G
	 HDAsKkTTniE7JW3lBo9lwxx+0WTZ0hAefkV8wJpeJvo5a3/g+BIDSZ8L30/vkAQm0N7+H
	 BiWlXl+tPD5vgjLGMRFfrWX/12OeL/lq/gIA/iZFpP4lx8Ld+hQ00mf9Z67hRmxfoTAaY
	 oWduPCpWcgIx4Ayem2B7IaEo2qogHnR+NrVy1fpq+iNcNlRmjbJ53azzungt7k6tD8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZYQjhe6l;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KDxbzedJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4CB3606A685
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 07:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4CB3606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZYQjhe6l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KDxbzedJ
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3p7xi3223476
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 07:17:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=gJFarSC+ZNf8GIFT3B5qkX8yfzyuOm+LNJD
	bOaXzxXc=; b=ZYQjhe6lTBGVZtKygEiA3J78WMTywFtIQ/5EMyruOk7jtNYetVb
	ZJL0oQrzctnhHnp1lAOYOJB0WpjKZpnFnSryOJELW2i1Kfwt3kmJ8Tbw7AW2iiqX
	ueS+gVp8a7IiiYSuX3Zmw12NrCwYANf5V9MiXtL6vBak6mfSOhWgnaxS9lYfsWMW
	2TObRmwREOaeg9cATTfNcWtkzf2sXC/4QZfARrVU80L4L84e2+aC1xXFQJeg6Rk2
	GNIUIhiJAJpE0gl3LgwI+atmvHZyk2fufy+oNfvRDSTaQ5K7259hWSQDBhlQxizs
	bXYD2SaQ4VrZFeMxnaykzDEekwufN3nICbA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4wh4bae-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 07:17:35 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so3637561a91.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 23:17:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798442255; x=1799047055; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gJFarSC+ZNf8GIFT3B5qkX8yfzyuOm+LNJDbOaXzxXc=;
        b=KDxbzedJXYKb21d5037d/cUzb3XoGZTvpNEgC1pxdoJKAW5jfSUoZJ25S2WTyGhJ2f
         zcBP7odZG+SzoHlpwvrY0hJZGcP4h7IpJRuKgj0tuYp0+9McxMmm67IZ8s0oj5VCG5lQ
         lX0abB5HCWaj4JSJfG6gD3qbgnLFDR0zCOP5OYJDjiBziPoLjBOfnN0UbpLVK7yxM+l/
         kQk2CrWvb21BG8nppaynBogQlvEYKw6J9cgXNVt0s4N93hF4m+pIK5JPw9MNpvlZLDcY
         XUiJtAPzT3co4erYz6Bb1Gnh8BbnOFRVNUNrN7tFFNm1EUBtImqXnnIkOfFJ9ZXnm5oU
         8/iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798442255; x=1799047055;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gJFarSC+ZNf8GIFT3B5qkX8yfzyuOm+LNJDbOaXzxXc=;
        b=E0khUmYVdSytmh/BwCdoxgMYWHoxtZVNs7rpgR8OXpGpaJanZKuFf8sIwK1i4RsR7z
         bsARak46w2yrf0jL9TpipvTtK1pE0UPtuvirU73B/3zo66nqGbod3VsC9+RWdaepAK3L
         /FGxaPH4p0qR11sPwHfbUUJJPg+ZDeSrlTz6xYjZ4t+HxnNcEnjXUkFalsHoQUPJFTLb
         +O3oihcTo9dlhH7KeM0K5unuCMc0Slkl4mWOkdRyRyzUeD+UrX5xozZx61s/OmRr1jFK
         k49yx4pl14te7NQ8CN5XR7YintQ+Gozz4lUp12U3BJW8l9bNIjHzIckqVknKC9CTVcA0
         irzg==
X-Forwarded-Encrypted: i=1; AL+hErFb0PvksUPDMaerfZgtpZGhoqDLV3L/hJQJvuctYm6ubWK/glADIycySxDqovTOop92PgjMAvHzMgKiJA7g@vger.kernel.org
X-Gm-Message-State: AB4q+uF9+APmShWDjGLOjEwQn4oBj+nkcwafqJt4uiveQV36sWx2zJZX
	iOAKHfoJ+xckb2epdOOIZa6w1OSrogz3BDa45Zeb9xevTosdknOKh48txM5gQjjnXx4X0gKHYs2
	gEJW9kj1rmwplIiNLjRMGV9+cn0hhJQVzfWdv0p16EETUKkiYAm1qJD0ScU5naDBgrK20
X-Gm-Gg: AZFdTZeyuuxvevVk9A1gtbTR1NH3WtD2PNWP4cuPrJyrMhfp7xQyi0osvotUxtyxMp0
	qnaxfkNDAR9Xhb6fCIhmcBMEJDNDl1354pC6N/FcPz3JDI8vzEwturLIATJg2OZ2zDwJ0tteOBZ
	JCyPo8q0aKQnzZupyrbLeBF8xrnDBya8z6WhS2UviqH0QSKnlY3LslfZAGZQ7FmYxvaUJOO+BHc
	u+tB2rIWA0Zg8IPwFYzxg0baKaMpka8O8q70kT64SnspFDtiMgHf0pphB2N/jiDvgR59jlTLXSq
	uESFHWfy0uQLCo0lT2Z7+LgVhDOYezPjBrFdGwkeQAC92ZdFq6yr9KphTPC2eBEw4wcZp7Ubemv
	O7dqBnyyyp1CIX6R8xZNj7petrQN1CWHOjdFfpej1a93H8Ht6HCBTiHpCi05DcuyIa6EkVwx6
X-Received: by 2002:a17:902:e5cd:b0:2f7:13f7:52b5 with SMTP id d9443c01a7336-2f771d443e7mr152650095ad.5.1798442254480;
        Sun, 27 Dec 2026 23:17:34 -0800 (PST)
X-Received: by 2002:a17:902:e5cd:b0:2f7:13f7:52b5 with SMTP id d9443c01a7336-2f771d443e7mr152649925ad.5.1798442254003;
        Sun, 27 Dec 2026 23:17:34 -0800 (PST)
Received: from perf-sh02-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f73c617507sm147778495ad.76.2026.12.27.23.17.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:17:33 -0800 (PST)
From: Yingjie Bai <yingjie.bai@oss.qualcomm.com>
To: Ulf Hansson <ulfh@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Mike Tipton <mike.tipton@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] pmdomain: qcom: rpmhpd: don't clamp NSP domains before sync_state
Date: Mon, 28 Dec 2026 15:17:00 +0800
Message-ID: <20261228071700.669791-1-yingjie.bai@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyNyBTYWx0ZWRfXy2k3QqW3SkYx
 /S6Pc9GpMY9TamsokcujsNPh8TSx/LtAuEO8nZ2rD1G4NFhrs7U4qeA1SkfFQ6+opSguiburujq
 quouqeX1eop7GU3rum40qeY3QcGxOxNd0ybeBnSi8f4cdObHYYVlQHuPFiBiY52NWFq2m6vd28e
 mykwubPJELny+nhge/ct1s2g+NDbhIIDmD9/CsefLwtLEGQVjwg0iGFhOKxugvR/+32MBs7ANFB
 yR6py8hiTYdRIhbJfIkHznfpoSbQSyN0XPO+6fMDsqqIEABoSeKBk5/sxAEnJFrrEeLu1xgftgW
 BAI+zCvCKy1M7PWcoZuaIIH5+qp7iai7uPjuigo5eaxoqNELJWrwISG+4WFKB0RX4MfHxxe3tsj
 T6Xed7ezYXQJRCVXSBFhX1yW/U+LY3MVlGYGySoC7GBYL7QJ3lVqip0XCmSuUNy05oz736LKFUX
 Xt3jrjhqmn7DC8IuAHA==
X-Proofpoint-ORIG-GUID: ISWbtHQcxvzx3N7uHu1iLCdirNPA6r5Z
X-Authority-Analysis: v=2.4 cv=dJkzC+Zb c=1 sm=1 tr=0 ts=6b320d0f cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=hcfyh57a_4aFt2VCkK0A:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyNyBTYWx0ZWRfXy+vJ5vpWdltE
 7EtVa/qAhTUOjBPQqCr0HAZmtWR46QUmRSI15N5Z37XMOLgrwgB4jV2NjHA94vnY1Z1njQEOSUD
 xZgJgQwtGk2vMT3au26OdQ65ZIrqRJE=
X-Proofpoint-GUID: ISWbtHQcxvzx3N7uHu1iLCdirNPA6r5Z
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 clxscore=1011 spamscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280027

Until rpmhpd's sync_state() runs, rpmhpd_aggregate_corner() clamps every
vote to the highest corner so that rails left active by the bootloader
keep their required level until their drivers probe.

Nothing the bootloader leaves behind runs on the NSP power domains (nsp,
nsp0, nsp1, nsp2, nsp3): across all Qualcomm devicetrees they are only
consumed by CDSP remoteproc nodes as temporary boot proxy votes, and
CDSP votes its own NSP rail through its dedicated RSC after handover.

When CDSP boots before all other rpmhpd consumers have probed,
qcom_pas_handover() drops APPS's performance vote and calls
pm_runtime_put(), whose asynchronous rpmhpd_power_off() requests corner
0. Because rpmhpd clamps that request back to the highest corner until
sync_state(), APPS's proxy vote remains held and CDSP stalls in its RSC
power-collapse sequence, stopping responses to both QMI and GLINK.

During boot this can trigger a deadlock: loading fastrpc synchronously
waits up to 5 s per unresponsive CDSP for GLINK OPEN_ACK, while
qcom_sysmon synchronously waits up to 5 s per unresponsive CDSP for QMI
subsystem event responses. When udev holds a soc@0 child during fastrpc
probe, remaining rpmhpd consumers are blocked behind it and cannot
trigger sync_state() until the timeouts expire, after which the delayed
unfreeze causes CDSP to assert in sleep_statsi.c:600.

Replace the open-coded gfx/gmxc pointer check in
rpmhpd_aggregate_corner() with a per-domain skip_sync_state_clamp flag
and set it on gfx, gmxc, and the NSP domains (nsp, nsp0, nsp1, nsp2,
nsp3) so APPS can drop its NSP proxy vote before sync_state().

Tested on SA8775P (Lemans Ride SX, 5x Before vs 5x After alternating
boots, 0 failed systemd units): eliminates all fastrpc endpoint
timeouts, qcom_sysmon timeouts, and CDSP sleep_statsi.c:600 fatals,
reducing sysinit.target median from 6.35 s (5/5 failing, worst 16.33 s)
to 2.38 s (5/5 clean) and multi-user.target median from 16.14 s (worst
26.01 s) to 11.06 s, with all 5 DSPs up in 1.26-1.46 s.

Fixes: 3a39049f88e4 ("soc: qcom: rpmhpd: Use highest corner until sync_state")
Cc: stable@vger.kernel.org
Signed-off-by: Yingjie Bai <yingjie.bai@oss.qualcomm.com>
---
 drivers/pmdomain/qcom/rpmhpd.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/pmdomain/qcom/rpmhpd.c b/drivers/pmdomain/qcom/rpmhpd.c
index 3f50e7d5dd10..4ed926f1c0df 100644
--- a/drivers/pmdomain/qcom/rpmhpd.c
+++ b/drivers/pmdomain/qcom/rpmhpd.c
@@ -41,6 +41,7 @@
  * @addr:		Resource address as looped up using resource name from
  *			cmd-db
  * @state_synced:	Indicator that sync_state has been invoked for the rpmhpd resource
+ * @skip_sync_state_clamp:	Do not clamp to highest corner before sync_state
  */
 struct rpmhpd {
 	struct device	*dev;
@@ -48,6 +49,7 @@ struct rpmhpd {
 	struct generic_pm_domain *parent;
 	struct rpmhpd	*peer;
 	const bool	active_only;
+	const bool	skip_sync_state_clamp;
 	unsigned int	corner;
 	unsigned int	active_corner;
 	unsigned int	enable_corner;
@@ -118,6 +120,7 @@ static struct rpmhpd gbx = {
 static struct rpmhpd gfx = {
 	.pd = { .name = "gfx", },
 	.res_name = "gfx.lvl",
+	.skip_sync_state_clamp = true,
 };
 
 static struct rpmhpd gfx1 = {
@@ -206,26 +209,31 @@ static struct rpmhpd nmxc = {
 static struct rpmhpd nsp = {
 	.pd = { .name = "nsp", },
 	.res_name = "nsp.lvl",
+	.skip_sync_state_clamp = true,
 };
 
 static struct rpmhpd nsp0 = {
 	.pd = { .name = "nsp0", },
 	.res_name = "nsp0.lvl",
+	.skip_sync_state_clamp = true,
 };
 
 static struct rpmhpd nsp1 = {
 	.pd = { .name = "nsp1", },
 	.res_name = "nsp1.lvl",
+	.skip_sync_state_clamp = true,
 };
 
 static struct rpmhpd nsp2 = {
 	.pd = { .name = "nsp2", },
 	.res_name = "nsp2.lvl",
+	.skip_sync_state_clamp = true,
 };
 
 static struct rpmhpd nsp3 = {
 	.pd = { .name = "nsp3", },
 	.res_name = "nsp3.lvl",
+	.skip_sync_state_clamp = true,
 };
 
 static struct rpmhpd qphy = {
@@ -236,6 +244,7 @@ static struct rpmhpd qphy = {
 static struct rpmhpd gmxc = {
 	.pd = { .name = "gmxc", },
 	.res_name = "gmxc.lvl",
+	.skip_sync_state_clamp = true,
 };
 
 /* Eliza RPMH powerdomains */
@@ -1006,7 +1015,7 @@ static int rpmhpd_aggregate_corner(struct rpmhpd *pd, unsigned int corner)
 	unsigned int peer_active_corner = 0, peer_sleep_corner = 0;
 	unsigned int peer_enabled_corner;
 
-	if (pd->state_synced || pd == &gfx || pd == &gmxc) {
+	if (pd->state_synced || pd->skip_sync_state_clamp) {
 		to_active_sleep(pd, corner, &this_active_corner, &this_sleep_corner);
 	} else {
 		/* Clamp to highest corner if sync_state hasn't happened */
-- 
2.43.0

