Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618506;
	b=YKtiQQsqhZnS7LrFMghkHIqrDK/4m9hi95IMa9sHayVJUfj63dMhvsPMI1Rgohj7u7Ay
	 v2fFzd83REbZUEt5iEY3TxupsUD+FQY2wp2gzy3LR+y2vmSut5VZC7LFhXeYfr97543Ju
	 Jf2PdAuhAh2LPkSaQU8gR2kGZk1YTyVpjZexe+689/D5mfAbIhDDq6umc5uJW9kMvkyUz
	 Hz4i/SWbTQS7cSt3EpkrgjMIvhjBYtM/oaRePZcYAfa7awwxsVIXkU74mApRgXuRsEJt+
	 whw4ND6NAltezA9+DB+iuRYygIht7n2u5LSOX0HF3xB5itv2lPsiXgPAlIOJxKA350Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618506;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mQcV2bVwv+Wxktkt+Mu50HAXL9aaWEUPSymM0nMLEc0=;
	b=eGTdxMqLgY58ARMbsZH0VocPedzlHY66Drz59Klz2a19g8LRmBgmvJJ7dQqBUKCeYQuN
	 lJUu6JWJhaLd7ZGf6LFLb9bfkwKLMMFG16JpEgrwxLF0qaraBgBprONPei3LZ9wKUlTja
	 nCUwnhNzUN5x1dXBbTwApKxoRTPD8/llxSc3SB1COtDMqCvxzA1IkNtEVT+4utqA96h2L
	 iOJKpBDjU51JhVODQySXfA09SDvAtTSnbhN0BLi7Qi2UNHEH4OjkcXc+gEmtTcZ6sVEHs
	 1tDxCMnp0m23qGOca/RV6ZEpvzVpZTNOGHEf5AU2MOOCC09nlUjzhkk/18fu4V4dTMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="odn85/K7";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="LgrQD/V/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF09460A3813
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 04:41:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF09460A3813
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=odn85/K7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LgrQD/V/
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746DQK546164
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 04:41:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=mQcV2bVwv+W
	xktkt+Mu50HAXL9aaWEUPSymM0nMLEc0=; b=odn85/K7T5hjZDJ8IF8NC9QvDU5
	I4DQ7u0JGngwFunwUVLythH2a8brW2lOc65+i1GtNRfgt2Ha3yQRnGb+jWm3vVIR
	5ezpvgwov0/GYu/zNt1okjFTCrI7I8frnQ/ztiro94BzhJASuY8f6c4DT31WMSsp
	awXoyTqkHc1ovj5So3mmJe9mvTPWym5ySK5jqF4DAUM1rL65JMDYweK6copAw+pW
	k1Hbz6lhTt0sQSsZkjIc0GBlhEyPI7zGYsUp0yLK9fvMIv6EdjN4nTXMP/xwV24o
	kZ0VZ204IBSosa3uQ0R5hNZYvI0b82yHncXv1IIreBperdE3ipWaSyeGgLQ==
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvwhcu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 04:41:44 +0000 (GMT)
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-86303784a96so2942109a34.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 20:41:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796618504; x=1797223304; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mQcV2bVwv+Wxktkt+Mu50HAXL9aaWEUPSymM0nMLEc0=;
        b=LgrQD/V/o2WghW/0Vx1W/VvWXeeE37DcaI/VuhO/bWEzNnrByI/kru58ZKBo1hcxTC
         Dlh9Tt3PW7IzcIzicPROCTc8Nl8Amon6jAFKHdXPwAW9G4zPGfaV2SUvNhL8FQ+7EPOd
         RLQBfEtL8U7Y4UySf8pdamn1BKO/59JLlfGuNUVN9z7s4Uxpj+aEEK4pjuVXVMI8hUhL
         V9ChkHIWHBu6JKbCAi02PbXdvPvfLeKejbnbdi/mKKa49zXAG2cxhAMsHo7xSWWYV7AP
         1sttlXmJFZ6GzLBTfvyalgOw5pahhUqzj0PHAIn1cm1qbsz+HFgI9A3f2QeomljPMhfL
         EG7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618504; x=1797223304;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mQcV2bVwv+Wxktkt+Mu50HAXL9aaWEUPSymM0nMLEc0=;
        b=mdVHpjczcqy44jzPthtl6M0sVI/JVd0xhP7eCbJGNy9AD+DK92bNKlBDoLInV+oP+/
         8Ov+EcTIR+4OFj+/X2q5ZG3cqg3MRLWs/BrcyGCyCKD+R2wVF8x2/MAH8OHRp09Je4Ff
         N+5ceG5PFT4/ObLgLWneElacgBuNwNsE+TnFHYDxZFsAdmUtFJiF3cIvK5gQJ45bI4sH
         cngaddpXoXB5DsJgZUTa9fFOoK4sgikvUCaiOp9lrEuFgxlFvtsoT+zghTACN4qM9+nv
         djzBDi+rhn8fx4UjU5IUI4j64q0m1OsA/FiMpJ28Wt4EjYZPJOPdH6spRd58xnmkX7QQ
         oVlw==
X-Gm-Message-State: APuU4Z+3R2TFV9lanuYipz3egLUX7HNHpXCX+smbIp82WEkbC2vG4c2/
	DRXE4pIpR60bw5f8MY3WCJIdvGJPU6tnmlmptX7mFVJscXwihcJm7xVDnd68d/IPkUqwLwnDg83
	acvz/nqC3cytC2JI0Yng1fevBCj3fmSEFe1uFmWh8DRxPj0fgqqrI10GaZXOtbdp9UgOs
X-Gm-Gg: AZFdTZex6Ro4SWuz5L8r8o6IlRSxdx49BNg4bTxiF5ADOhdXLcy6KGcd+9cKm7ty2u0
	rEjQFd/2PMzJYq5YOgG6wLq8ebnXQgX3q6bARkTNze+niaOlu0xMU1HCG9W0VGSjrWl421DWl7x
	k4u5vfStjFHEEkqAHDbq0f95MSZ1D5ZKqE+DjU0zz7iOWhwhicWOg8XWAMpCzduSN1fHwUlZLUO
	i1o32IQYOhKDnkiHm0eSOj66pis+yxixrAJYHQ7Iyat9r1lgDPxlPbIghEy8MtSBH/W+CcBQzhk
	4dC3TAoWS0JbuE8nS15jamhiG+rX0UpzlH8nWf9P6rfXpe18c+nV1TRkP8TFniax9QSiG3WjjII
	lQfpXXBY+vdnaUr2qecVMQsAdKvn5v5Qy3z4TsTA3xVUXdYgov7ryaw9zbyyV3kVxALnm8vzK8L
	QpkuVCjg28Ve56xKMIIgmP3soFD9s=
X-Received: by 2002:a05:6830:2e13:b0:84c:85e8:f922 with SMTP id 46e09a7af769-863f8a3009dmr10658780a34.26.1796618503950;
        Sun, 06 Dec 2026 20:41:43 -0800 (PST)
X-Received: by 2002:a05:6830:2e13:b0:84c:85e8:f922 with SMTP id 46e09a7af769-863f8a3009dmr10658762a34.26.1796618503543;
        Sun, 06 Dec 2026 20:41:43 -0800 (PST)
Received: from hu-eserrao-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313082sm9673591a34.16.2026.12.06.20.41.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:41:43 -0800 (PST)
From: Elson Serrao <elson.serrao@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Rob Herring <robh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        Elson Serrao <elson.serrao@oss.qualcomm.com>,
        Peter Chen <peter.chen@kernel.org>,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH v11 2/5] usb: misc: qcom_eud: add per-path role switch support
Date: Sun,  6 Dec 2026 20:41:26 -0800
Message-Id: <20261207044129.1730979-3-elson.serrao@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207044129.1730979-1-elson.serrao@oss.qualcomm.com>
References: <20261207044129.1730979-1-elson.serrao@oss.qualcomm.com>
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
X-Proofpoint-GUID: iI8hS853ZVwl-TTPPzgSGjYYyaPvB6GM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMCBTYWx0ZWRfX0LJ8LCtPrLaK
 6TtzHPjB8QlYZN7ie0cnVEqXoRTPliMNPH4jdaKaNsgk437Xi/aU2qZbw+tkcKUQ6Gs41ZXjrZs
 AdxCnoGvlVkF/3PYNZtkTN14Yb12bNCUyWbMbPbvpW7RLJB1IPMXjJsaYZ+xN/hsZdHm7idFn/a
 SdcMuMKU6UtCM/bZ/P62GuWPUi8j/+F5bSilBSxOGImGlrjRAh5c1ttgAKGFS2vvtkI9HuzHbDa
 DDeO9/yHd3bYpTuADbZoBNdRcEpoo6aM+CuUHR/RjOZg3D158SYIxfPiroCh/G83ZyrhIz/4E93
 aRWa9NYeQHDsZykwW4HQ0w05a01s+zZWyIXwtnwJTP74GSmACpw5PQZ5XU3/L9Q7Wr7s2+hGUG9
 drYYbg62EajrDdAZSWTgL6hGTkYz40iHRpgHtDxppEG8TssjAPuBO0IAV45DoiRFMXewfqmxs6G
 yGVrqrH88jGYP3ASNJA==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b163908 cx=c_pps
 a=7uPEO8VhqeOX8vTJ3z8K6Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=bTsxaXX5LqAJq7Yjil8A:9 a=EXS-LbY8YePsIyqnH6vw:22
X-Proofpoint-ORIG-GUID: iI8hS853ZVwl-TTPPzgSGjYYyaPvB6GM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMCBTYWx0ZWRfX/C7ebm8+jBjA
 VUmiogydJs+O6TFmhCHVJ+fwptBiabdKfdsbca+uOfNASCdlfiXNa/FmLI6GHdIu4nmzkgzFzI6
 TEU93/MpeTNLaABVcDNXZjp8k/tBqao=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070010

The EUD hardware can support multiple High-Speed USB paths, each connected
to different USB controllers. The current implementation uses a single
chip-level role switch, which cannot properly handle multi-path
configurations where each path needs independent role management. Since
EUD is physically present between the USB connector and the controller,
it should also relay the role change requests from the connector.

Restructure the driver to support per-path role switches and remove the
chip-level role switch. Additionally, as EUD need not modify the USB
role upon enabling, remove the unnecessary role switch call from
enable_eud().

Reviewed-by: Peter Chen <peter.chen@kernel.org>
Tested-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Signed-off-by: Elson Serrao <elson.serrao@oss.qualcomm.com>
---
 drivers/usb/misc/qcom_eud.c | 107 +++++++++++++++++++++++++++++-------
 1 file changed, 88 insertions(+), 19 deletions(-)

diff --git a/drivers/usb/misc/qcom_eud.c b/drivers/usb/misc/qcom_eud.c
index ce7469aa21b3..b5334665ba33 100644
--- a/drivers/usb/misc/qcom_eud.c
+++ b/drivers/usb/misc/qcom_eud.c
@@ -46,12 +46,16 @@ static const char * const eud_port_names[] = {
 struct eud_path {
 	struct eud_chip		*chip;
 	struct phy		*phy;
+	struct usb_role_switch	*controller_sw;
+	struct usb_role_switch	*eud_sw;
+	struct device_node	*np;
+	enum usb_role		curr_role;
+	char			name[16];
 	u8			num;
 };
 
 struct eud_chip {
 	struct device			*dev;
-	struct usb_role_switch		*role_sw;
 	void __iomem			*base;
 	struct eud_path			*paths[EUD_MAX_PORTS];
 	phys_addr_t			mode_mgr;
@@ -141,7 +145,7 @@ static int enable_eud(struct eud_chip *priv)
 	writel(EUD_INT_VBUS | EUD_INT_SAFE_MODE,
 			priv->base + EUD_REG_INT1_EN_MASK);
 
-	return usb_role_switch_set_role(priv->role_sw, USB_ROLE_DEVICE);
+	return 0;
 }
 
 static int disable_eud(struct eud_chip *priv)
@@ -293,12 +297,15 @@ static irqreturn_t handle_eud_irq(int irq, void *data)
 static irqreturn_t handle_eud_irq_thread(int irq, void *data)
 {
 	struct eud_chip *chip = data;
+	struct eud_path *path;
 	int ret;
 
+	path = chip->paths[chip->port_idx];
+
 	if (chip->usb_attached)
-		ret = usb_role_switch_set_role(chip->role_sw, USB_ROLE_DEVICE);
+		ret = usb_role_switch_set_role(path->controller_sw, USB_ROLE_DEVICE);
 	else
-		ret = usb_role_switch_set_role(chip->role_sw, USB_ROLE_HOST);
+		ret = usb_role_switch_set_role(path->controller_sw, USB_ROLE_HOST);
 	if (ret)
 		dev_err(chip->dev, "failed to set role switch\n");
 
@@ -309,11 +316,32 @@ static irqreturn_t handle_eud_irq_thread(int irq, void *data)
 	return IRQ_HANDLED;
 }
 
-static void eud_role_switch_release(void *data)
+static int eud_role_switch_set(struct usb_role_switch *sw, enum usb_role role)
 {
-	struct eud_chip *chip = data;
+	struct eud_path *path = usb_role_switch_get_drvdata(sw);
+	int ret;
+
+	/* curr_role tracks the role from EUD's point of view */
+	path->curr_role = role;
+
+	/* Forward the role request to the USB controller */
+	ret = usb_role_switch_set_role(path->controller_sw, role);
+	if (ret) {
+		dev_err(path->chip->dev, "failed to set role %s for port %u: %d\n",
+			usb_role_string(role), path->num, ret);
+		return ret;
+	}
 
-	usb_role_switch_put(chip->role_sw);
+	return 0;
+}
+
+static void eud_path_role_switch_release(void *data)
+{
+	struct eud_path *path = data;
+
+	usb_role_switch_unregister(path->eud_sw);
+	usb_role_switch_put(path->controller_sw);
+	of_node_put(path->np);
 }
 
 /*
@@ -348,8 +376,11 @@ static int eud_find_tcsr_check(struct eud_chip *chip)
 
 static int eud_init_path(struct eud_chip *chip, struct device_node *np)
 {
+	struct usb_role_switch_desc role_sw_desc = {NULL};
+	struct usb_role_switch *sw;
 	struct device_node *controller_node;
 	struct eud_path *path;
+	const char *dr_mode = "";
 	u32 path_num;
 	int ret;
 
@@ -380,14 +411,61 @@ static int eud_init_path(struct eud_chip *chip, struct device_node *np)
 				     "failed to get controller node for path %u\n", path_num);
 
 	path->phy = devm_of_phy_get_by_index(chip->dev, controller_node, 0);
-	of_node_put(controller_node);
-
-	if (IS_ERR(path->phy))
+	if (IS_ERR(path->phy)) {
+		of_node_put(controller_node);
 		return dev_err_probe(chip->dev, PTR_ERR(path->phy),
 				     "failed to get PHY for path %d\n", path_num);
+	}
 
 	chip->paths[path_num] = path;
 
+	of_property_read_string(controller_node, "dr_mode", &dr_mode);
+
+	/* No role switch needed for fixed role controllers */
+	if (!strcmp(dr_mode, "host")) {
+		path->curr_role = USB_ROLE_HOST;
+		of_node_put(controller_node);
+		return 0;
+	}
+
+	if (!strcmp(dr_mode, "peripheral")) {
+		path->curr_role = USB_ROLE_DEVICE;
+		of_node_put(controller_node);
+		return 0;
+	}
+
+	path->curr_role = USB_ROLE_NONE;
+
+	sw = usb_role_switch_find_by_fwnode(of_fwnode_handle(controller_node));
+	if (!sw) {
+		of_node_put(controller_node);
+		return dev_err_probe(chip->dev, -EPROBE_DEFER,
+				     "Failed to get controller role switch for path %d\n",
+				     path_num);
+	}
+	path->controller_sw = sw;
+
+	of_node_put(controller_node);
+
+	path->np = of_node_get(np);
+	role_sw_desc.fwnode = of_fwnode_handle(path->np);
+	role_sw_desc.set = eud_role_switch_set;
+	role_sw_desc.driver_data = path;
+	snprintf(path->name, sizeof(path->name), "eud-path%u", path_num);
+	role_sw_desc.name = path->name;
+
+	path->eud_sw = usb_role_switch_register(chip->dev, &role_sw_desc);
+	if (IS_ERR(path->eud_sw)) {
+		usb_role_switch_put(path->controller_sw);
+		of_node_put(path->np);
+		return dev_err_probe(chip->dev, PTR_ERR(path->eud_sw),
+				     "Failed to register EUD role switch for path %d\n", path_num);
+	}
+
+	ret = devm_add_action_or_reset(chip->dev, eud_path_role_switch_release, path);
+	if (ret)
+		return ret;
+
 	return 0;
 }
 
@@ -404,15 +482,6 @@ static int eud_probe(struct platform_device *pdev)
 
 	chip->dev = &pdev->dev;
 
-	chip->role_sw = usb_role_switch_get(&pdev->dev);
-	if (IS_ERR(chip->role_sw))
-		return dev_err_probe(chip->dev, PTR_ERR(chip->role_sw),
-					"failed to get role switch\n");
-
-	ret = devm_add_action_or_reset(chip->dev, eud_role_switch_release, chip);
-	if (ret)
-		return ret;
-
 	chip->base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(chip->base))
 		return PTR_ERR(chip->base);
-- 
2.34.1

