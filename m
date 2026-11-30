Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053571;
	b=v6zXubRTvbqIUeP20xt1dVPj6gGrmcFFUVYzUKHgn8n8pD6okcVALCCX/Es0ScZzmBtQ
	 bMWclF5g75O65dl5h8CBgDIf4utoNOY4JdqWeVyY1GMoGQuVwOGoy86r+gyG/CSt+oKan
	 64RJltr0pA8CR3IADslCGVNlQ381vy+q3t0UlfAgPsjzr0E0GTUhcbH9rCrr3WGHIwAHT
	 AlkRtGaFTNVdXmYi+X+ulhKpWmiloA5KUTKFsKw+UeMbpJgzUunsk1/PD0IfpeK9VnOpT
	 pgJXuEG24xrfMRULxPZrzcNLEItJPZv1IzbMfVbzZ1U6aZLVVXGjJ2lhU2WrvJX2v0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053571;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zHbGwRxtN5YO1rucSITryObr6jeiiWYU87NoZY4gjcs=;
	b=uUWuHsHuz2kVQfnqFq3aSGidp5JthVgujNZ626PsWdzYriEV+ucML7+UPlW/LH1GMsVd
	 b6P9lJoPnwgpAlO26EmzSo4LN8TlXbSQog01Uj3RQZfD/t9pPWO/lCDGJicy5xcMQ1mP9
	 tL0ybuJiZ5NdQoxDp4ZhpiBBOdJZaPiZbyBoyWR7Cg4taGuypLxWxAqxO9up5PPDFs0Mq
	 T27Tf6VkRaPKjacEntp48k/Iw+xG2kLMB7huGwH0JD/TcShULUTOyeYXsfST1kBsnvPhj
	 f1I8jQQHNavMGJFNd2yyMv6qVxYGOA7H7p9ZwMfGEIeR9rDB6v7DVgUn7l6qX852qIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="M8dcgC/b";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="VLe5rKd/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D041606A320
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 15:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D041606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M8dcgC/b;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VLe5rKd/
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFkApJ2837096
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 15:46:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=zHbGwRxtN5YO1rucSITryO
	br6jeiiWYU87NoZY4gjcs=; b=M8dcgC/b2YRFK405ahmgoG6+7Fi63OJyHpVt0B
	Xx2b6TnQe6iYP9FwKfc+qx62V/MP99JxE9iLv81PPeNJjCN8j1EgknUxLL7+C2gj
	qWMWzRu5uFlnmezvn8PjTSxWnNp54AXhPin6TTXkCikQt3jXYr9Zk6mDyz3LEl2h
	atuhpukwEn5ikebvAA6m05+JNWjrStj9rkkuQqatgh0lU3nqs+h1Ir4cpbCOCAd1
	nLXInzGuSwlkC32+mNm99orj+joPN7fTl5m9gBbC3Y9Gx7h2LHiYD7EQrbKNfO7s
	zH1tXN9B6sU0rhb8P3+oMSBSL1Y2Gr6+9+P9p18SkqBwfY1w==
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477j4ph-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 15:46:10 +0000 (GMT)
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-5437a1d6688so1450259b6e.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:46:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796053569; x=1796658369; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zHbGwRxtN5YO1rucSITryObr6jeiiWYU87NoZY4gjcs=;
        b=VLe5rKd/t/BBB4VK+XZqGFKzIuM8VqipsaQBi9/MMvscui2ikEYI3dHBirKeRHnm4G
         5EqBEzWTq1k/uuL3IHF2MQ61mvySiiw2ZUhKAXOdPZyf2aGXWUSmFwmYAUOxiEZ4ZXnf
         MQMDuuLLYJ59kuqTF493joc1oAIWkArL3uOL1LcsnehpLla2kh0Qs0kIrJcHxO4RbzKa
         DB0Ha3El5mC5x/2EFUiHhDEeOz+uLSOEzby0nGerLfUQ4B12+iuuh1Gu+u+tdFrVlPkg
         dD8nymSjuIWrByfO00R5Zu5oME0FehFk5nGiDy/WqMNhJ3w4q2ulcHk/U0yzSW5V5Psw
         f1hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796053569; x=1796658369;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=zHbGwRxtN5YO1rucSITryObr6jeiiWYU87NoZY4gjcs=;
        b=KY7ztudpWOzQg8x+ixin1B6FhZXxNH8ZTB5G4g+gy4axcj4F2ZM1bJHgek5BauCT4u
         j3o6qeXUeYX7GBMhN+4XlZ+zXK9mWHrY8MBN0FFpQ88WsDcP30HVlKo2ykc/0PJIXsSw
         0o63tagMiiaLbJYiah4XPAHa1DPIX0D9qHw/RQWlb//yXkHWqa97iWNC2oL68jFK4bQQ
         0Ilz0w7NWwW93bo8tBTIZWEp5t1ANwUA/L5moYxFkTgq8IQax8IuvVGfD1kawg2FZ25H
         Ols6CkWrZyJ4vCIQbwyzvbQQn2Ny1H6Gq6d5qiAAzv0L5rz5nmQzAWn8PKXCnxHrZq3C
         crXQ==
X-Gm-Message-State: APuU4Z9Eg6wZmM9DW50eTIgGaYQqjpHyyWApIbC7y2N9PvRwyGjiXm7e
	q6Sv8aQnWgklEwYxxqlEwIHb4Un3XsAKxTU9axgEd4dwkuviZZ3z4aZ3/bqE4HD4x7rervSy8bs
	YhkD7g8BFCBU7GdaF0AVbAcbwP315M8zy7ycTRifY1+X85QnoQJZnb80XDCTRQYjotdLz
X-Gm-Gg: AZFdTZdLC1XXNx1ywhpkAtujTQ2aTMGgexjUbb985VSv/zebM7JV7KwwfvJWQyi135X
	JQ9CtAIhVRzm7eEl5HsCUJHzvvo0oom1Bcki0mLIeHG3R9y4pAebZh/KRq4+sVycMRqIY/UcrIk
	q1MdGLkpxjlRLk7/gRJURvu0kvn4Zjgue35Q4AJRT+T7ZlcEPZ3Gc9Bx7cBemiF51AnylvB4eNL
	hroslftZKPZIXTdn+ZXEhtyR0MSGnXvKY39yih2e+N3+Hn9M8zhSEHR5CczYttbyaLBrSwMMqWW
	Hg5dt0MtveGOdWP6iU2ibxitcyrDY3zXA6kvcm+AK3Y2/r94pNVDuEnuhpGPjbYxFgRUtB+W0nO
	4YbgYuRnxBpbpRu6n3Rdb17kknEXpLmwgmXU4lpyM74YOGQsr03J9jL92FW4ASKicE4ri2QKTgC
	v6IfmsgQs=
X-Received: by 2002:a05:6808:3199:b0:4e8:b729:3ebe with SMTP id 5614622812f47-57a0b953d28mr52545795b6e.4.1796053569344;
        Mon, 30 Nov 2026 07:46:09 -0800 (PST)
X-Received: by 2002:a05:6808:3199:b0:4e8:b729:3ebe with SMTP id 5614622812f47-57a0b953d28mr52545738b6e.4.1796053568815;
        Mon, 30 Nov 2026 07:46:08 -0800 (PST)
Received: from KDYBCIO.eu.qualcomm.com ([2a02:2a40:15fe:b200:ac49:a7ee:c83f:43d9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b9add26sm65853096f8f.44.2026.11.30.07.46.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:46:07 -0800 (PST)
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 16:46:04 +0100
Subject: [PATCH v2] soc: qcom: pmic_glink_altmode: Disable TBT/USB4
 negotiation for now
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
Message-Id: <20261130-topic-pga_nousb4_glymur-v2-1-a240dfb2331f@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIADuaDWsC/4WNUQqDMBBEryL73Ug2FS396j2KiMZVF9RoVqUi3
 r2pF+jPwBuYNwcIeSaBZ3SAp42F3RjA3CKwXTm2pLgODEabFBEztbiJrZrashjdKlVStP0+rF6
 RbSp8pPcqMRmE9eSp4c9lfueBO5bF+f062vDX/nduqFBpqilLKDW61i8nEs9r2Vs3DHEIyM/z/
 ALxEhlgxQAAAA==
X-Change-ID: 20261117-topic-pga_nousb4_glymur-ecfb1863b427
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796053567; l=2449;
 i=konrad.dybcio@oss.qualcomm.com; s=20260604; h=from:subject:message-id;
 bh=8GV1gYVrhPPlMk8rtb6ky/XYdpG7jGPR6xO53unWOiE=;
 b=5e67w//7GandXbLkd/G9GH7t/+XKB1A7XFQsdGPAtKhCx7oDWMpJDHkkmv3onehLSKvDtyeia
 KP4vdJu+aJmD8U7iJhxkhFSls1m4L9NMkYGVzPbXKxQ8SN6wPohzoxQ
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=SGRRMmlLTuP/lGKdQ0f4KPvxn8VVsXtXaTpdGc8i82c=
X-Proofpoint-ORIG-GUID: w-HcXWPl3x8esdMfgWWpljQhwLmYtF8t
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MiBTYWx0ZWRfX91r3IM70kjJX
 YhYZNLVpTnTIqrWmpnNK/n2MsKhnE2okR4IMpsvc2KA4ryzDVi7HJnUBk8H2lczSM/1OPckiTZI
 n7sJLaslAtAT8kB0OifxAu6Y/ajWCbQ=
X-Proofpoint-GUID: w-HcXWPl3x8esdMfgWWpljQhwLmYtF8t
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d9a42 cx=c_pps
 a=AKZTfHrQPB8q3CcvmcIuDA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=qTGeEKirSk94T24DpoIA:9 a=QEXdDO2ut3YA:10
 a=pF_qn-MSjDawc0seGVz6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MiBTYWx0ZWRfX6sZtOf1cPVsf
 OEvuacbg6FTNMmnnTLlLhy9UB4yYKtRQG2wKsQs8RSb9MuF/I15nyNcWzK07a0ci+ToY32Ke0uH
 pcI6nrZh+v7zhBE/tPafL4339YQzQJs1RJL+iM0xtNY1/q1ucf/4HtrmsdLKily5FdNZtJJ+uMe
 0QFU1PFdOKcQzIJay6qtRnr3T9pw4fkiXQ5TQmI0B01+zf9ywySjIS4TPTSe9GK+JMVLkamI/0j
 94u0JUtzvvXNHP4P9a8MP6E7t1d2H9H+pDoE1LgETjog8xaLsBjTQp2c95IOYhYSJI3KwK2hvJz
 xKKu7bX4/KfMS7r4H4w06HSE9U4I2NlQjIwg+Y9DDOC1HHq4VIiCSWpdqk29JmfY7sFhrZhuLkc
 ofpvDyIz+mbJHLDww9ezQQEbiSDtM3pb054zXNgnkfLG52ueNYktNEcyJSLf15SJZUpSVp9U/xu
 UyQmv5Z2qAEKgEPjumw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300062

Some platforms (like Glymur) accept a versioned flavor of PAN_EN,
allowing to specify a parameter that denotes the OS type, which
influences Type-C capabilities. In particular, there's a setting for an
installer image (which implicitly doesn't ship all the required
drivers) which disables TBT/USB4 negotiation to let the connected
devices fall back to USB3/DP mode cleanly.

Utilize that.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
Changes in v2:
- Turns out not all previous firmwares ignore the argument.
  Flip it back to zero on things that don't claim compatibility
  with Glymur.
- Link to v1: https://lore.kernel.org/r/20261117-topic-pga_nousb4_glymur-v1-1-0ede74e620d0@oss.qualcomm.com
---
Tested on Glymur with SOCCP.FW.2.1-00267
---
 drivers/soc/qcom/pmic_glink_altmode.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/soc/qcom/pmic_glink_altmode.c b/drivers/soc/qcom/pmic_glink_altmode.c
index 9e8e103ef8592a8da6ad19d80ddd7961a5ee916b..75692a99dc8bca74a6601a67ab7d1ed4b43c70af 100644
--- a/drivers/soc/qcom/pmic_glink_altmode.c
+++ b/drivers/soc/qcom/pmic_glink_altmode.c
@@ -32,6 +32,12 @@
 #define ALTMODE_PAN_EN		0x10
 #define ALTMODE_PAN_ACK		0x11
 
+/* These fields are ignored on older FWs */
+#define PAN_EN_OS_TYPE		GENMASK(6, 3)
+ #define PAN_EN_OS_DEFAULT	1
+ #define PAN_EN_OS_INSTALLER	2
+#define PAN_EN_VERSION		GENMASK(2, 0)
+
 struct usbc_write_req {
 	struct pmic_glink_hdr   hdr;
 	__le32 cmd;
@@ -563,9 +569,16 @@ static void pmic_glink_altmode_disable_work(void *data)
 static void pmic_glink_altmode_enable_worker(struct work_struct *work)
 {
 	struct pmic_glink_altmode *altmode = work_to_altmode(work);
+	u32 val = 0;
 	int ret;
 
-	ret = pmic_glink_altmode_request(altmode, ALTMODE_PAN_EN, 0);
+	/* Set OS to installer for now to restrict USB4/TBT negotiation */
+	if (device_is_compatible(altmode->dev, "qcom,glymur-pmic-glink")) {
+		val = FIELD_PREP(PAN_EN_VERSION, 1) |
+		      FIELD_PREP(PAN_EN_OS_TYPE, PAN_EN_OS_INSTALLER);
+	}
+
+	ret = pmic_glink_altmode_request(altmode, ALTMODE_PAN_EN, val);
 	if (ret)
 		dev_err(altmode->dev, "failed to request altmode notifications: %d\n", ret);
 }

---
base-commit: 3dd8c790a7b7027abdd568e36db5e82ffaea7c77
change-id: 20261117-topic-pga_nousb4_glymur-ecfb1863b427

Best regards,
-- 
Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

