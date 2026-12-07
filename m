Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796618512;
	b=DAKgzZFWahzbNSuqfsG5xoODRgLU7hFN357ZVMoxJHwigdfg1pTdJ0yNre9n4J5wUXHo
	 8j7GVCyLxJyYU21u1uJPDGZtFPocPFeBB08vwrLAYo50Gt2TOYZoAbVMG9Uaau0PcYNUY
	 YYqxFR2yDGckVMduIS6BvuS0MHgAcNikYXLNIYqbVcAmSp7ZYGEJ1tX1GoxUJBmvxdUnC
	 lIOmADjrbDwWD66rMXixsOiiHx8M36tW5NnKCND4mD/TN2hvtTeGNhXY8yUL89nbGw47A
	 TPhtC071Hp6ErCDDOayOHv9pr6RnX2UutrToCNv32wEkBYQ5rl65+SPYBZusvA6SYIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796618512;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kP+gI64LcG4NeNIlax1xyZdMxk9hZdSdggJZ0wvfEwo=;
	b=gV/bVSn5HkVWXj78pVQu+zeT4WC3hzCzXpOMo7rKiuFlIxN7ug+OMesdG3cQiI+FgBMy
	 IETNSaVpbn5icjpESK/owzZWAqaH+ACJELYccQrnexLbhHCHid4k+Xc1FapwVMwctmM5d
	 pU2IybwOHLOEL0OlrhJe2CXRsbCJtDhMK0t/XaO9JUxXEA8RkwdQ0jzmwURwTuhaQH4Ha
	 4BKs3NL9hsF8vPBGgnhps1PSfoUobypAZAiFasIfVvxQi6zh7kEpXm2BJEWc/xouQ2YIZ
	 74/E6b3zKRs5oxzmMBwm/LjxcC37hQpSO6loS8i9TylSCl5i15Q9WxVFHOVRgGRO7FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WGyXJ3XD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EMLInr88;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E733660A2621
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 04:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E733660A2621
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WGyXJ3XD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EMLInr88
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746Nk12185486
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 04:41:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=kP+gI64LcG4
	NeNIlax1xyZdMxk9hZdSdggJZ0wvfEwo=; b=WGyXJ3XDNlasrElWWebHuqga6dm
	QpZYMPekZveXyakMVF6/NTNlAVN1NmZimdlGHhS3opPCNyh0GVWfOOPwGDvPbUyd
	SBTb1scZEJkVPjwINxpJ0uROrUINFDyWoAyvpiR5zNY0CjLN9A59xhBxIaG0uheE
	HjUq17nQaOYJktRkxOODqDojk5HRN8mPO7KwJQ0NRMkfXqCMP4fCm6V03nIK3XDK
	pKQZNJ//SjQ6o1B+elQowRXoBwvHjT5xdTPWAMZfw8JadeNA02coDVuOg9dH8Ig9
	jiN0329tWHQOMOan8YYk72l3ExesiEt1ZEcqa/4wH+pO0Cd3/YWWrseqLew==
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjtnjf4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 04:41:50 +0000 (GMT)
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-86285932977so3569483a34.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 20:41:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796618510; x=1797223310; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kP+gI64LcG4NeNIlax1xyZdMxk9hZdSdggJZ0wvfEwo=;
        b=EMLInr88QOUY1a+a4wHvw6E5bR5M4LTR7xggrG0jxznhcaF3sG+kOBAIjMAWe5lJ6g
         UgNNNAd1HJb9Pf7qL2lFnya6CljWSlX0YaCW4RZngrYXrwwr9iOHnzoJMRr7JHzQ6zkB
         RW4hrqTLmkZ6T10q6IK5EIFpBpqF8oNehUDDD39PcMQvN48L8ym2S4fuaiK9agvoo682
         JpSqq2jybVFP24TG178qioSRVQAYbUIJPL6k3BAySfy0XY9Hb6TQ4hp4xkFPI0m7SWGA
         JsA5U6rYt6Dq1jl9kgMJEiGKZmOVNcKdQNAMmsacUxM+LMUAYIQN9f2w+yGAFwGR/R0u
         3X5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796618510; x=1797223310;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kP+gI64LcG4NeNIlax1xyZdMxk9hZdSdggJZ0wvfEwo=;
        b=0lINHf1geNk/MwR96kumzy4GnU8ruYaj82Y0RWKtQeuR8482+uh3P0kx8Z8qYuP/G+
         k0qvSHlq0Hfv00j1wOqKVTsH+CbovEvTqUaHU5qwpD6we+kepe3dm5XfmpcSBDX2KB1F
         1/ZPh4xrUQw/8VZl+b04GPi5jLWd8FkQZPXzDBRi7TP566GHPG08m5I8TWvtebhMcbDN
         WMvK9iuih4s5bxkHizUPW5DoelkC6wm8bULoKsasrIJvdqXd7/CQrbU6AxV3LJBFn+Sv
         I4WGtVbwkShPUrxF3vpAN57MmVOfe3K0RDnt1paTh1RsnCnUia270bX+qLGR1plapfG8
         aLYw==
X-Gm-Message-State: APuU4Z/XvnDXBl/rBQKY+TNAqytP1C3+I404GIc/YMlV1zev4Ql9bQxD
	zYybC2jr2BMdFA5JWkgpUWNOx8DpMWjMvSI//CAund5z5HPOzs1ypHGOnMKkb6fynvF9SqJg2JL
	bMeP0mgVAvQ8Jj8MPEtH+FFYxXevDu7MSZqX74Qb5BqyfsAsHpQ8VAmY7Q26LeOwzU29w
X-Gm-Gg: AZFdTZfYD5+jlqbhel0XhuDnM0lbxIUR3D4kUq25cclqyWbObGnZ949LIUFw1xxoH7f
	cEx47WFf9UpAJbiejli0ybp0JmJ0KJfqyy4cabsRbT4ZAoAnB7dTWOgAGj72nHYMNxE7S1+Xcp5
	EGeOvFQM8bWPER0HMKC8MAlNIRQWpUTZYDTBvSJ3GbcTOqL8dmZfqY1AVs8xuJNEPms5PlNjKp4
	AFnV6SjEof+vC7HdjldcnnJ2tb6D+5jRI2iVaKdiHMqqlroiPfPy+C8kMljbZJdaRFL2I8ccwPe
	3MH1LovX3LrDF9QiJnpYts+j3HzUQDiwSH8fRcu162ZbbvfHyFY+f4/U2rXEFYLQyJqqqa2m9Cs
	pj95pP9lqcPd2tdKFL4XaMgCz94oy/mirFwa3dXSjVm5yMnF5FuFe45exvGa04jK59EkfejubNN
	5lDF3Uckjlk9VvGoixoCJdmytKY24=
X-Received: by 2002:a05:6820:5208:b0:71b:e2fe:5af2 with SMTP id 006d021491bc7-71bf21c49d4mr6479485eaf.78.1796618510131;
        Sun, 06 Dec 2026 20:41:50 -0800 (PST)
X-Received: by 2002:a05:6820:5208:b0:71b:e2fe:5af2 with SMTP id 006d021491bc7-71bf21c49d4mr6479472eaf.78.1796618509630;
        Sun, 06 Dec 2026 20:41:49 -0800 (PST)
Received: from hu-eserrao-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313082sm9673591a34.16.2026.12.06.20.41.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:41:48 -0800 (PST)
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH v11 4/5] usb: misc: qcom_eud: add role-based EUD control
Date: Sun,  6 Dec 2026 20:41:28 -0800
Message-Id: <20261207044129.1730979-5-elson.serrao@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMCBTYWx0ZWRfX7PVL7BACzfwA
 6cTAETQO2pQI4/nfBqxuNincDQjmAH1r2KpKOTlEbW8zwxeVKf/u7EX537dq4F+9DqTtaCB6bTX
 5C8qkq2KFLydnipY2Amzdewii6mEWzPqD8JYUb9mLwzaAruyoECEaU693DIVgDXI81GQUqXyrAM
 IvJNGf6y+YeJIW1KANk4UfPCc7g88ygqSfPSJYJw5CbA+OkEs/L10y37Ci3yQnhVs/7+xeMcw4f
 FKECGe0Ndz2LAbBhteEIC/OWZzkF4BX2GgipoGea4UG6vm7rILCcKmNYgfTLGndSEgFxIkSXUcp
 DvwXNItFTdEuyyC03UFMuklKcfySxd1zjEL7Y/vuSyBykRnH7Zak7SCvalrMVtHZrDGw68v/9ED
 uVnl4lljCZimxuBZlrYDLHqF/EdspkJzGQtZWHCHhTEFY1LAvhUx0zOKkK+96YqLPUYsiVxtDPr
 blTOSmZjljkROISk2Ow==
X-Proofpoint-GUID: wH8AbvByBBAYJjSeMCdy7DS_VquI1-Xr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMCBTYWx0ZWRfX8VZIPhIuJimu
 +T84uQULDqt4C1qTOqdA4mqOLhsR5L4jFUn8RNLL8XVio82JdTCfFn2Mx7ArFVEOZIMdHWy4uho
 szNe0neUHivgDQf7Q2E0tjHhvHpHfSY=
X-Authority-Analysis: v=2.4 cv=c4U+0h9l c=1 sm=1 tr=0 ts=6b16390e cx=c_pps
 a=OI0sxtj7PyCX9F1bxD/puw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=YKK-c5bBAu3nLoGgrlsA:9 a=Z1Yy7GAxqfX1iEi80vsk:22
X-Proofpoint-ORIG-GUID: wH8AbvByBBAYJjSeMCdy7DS_VquI1-Xr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0 impostorscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070010

EUD functions by presenting itself as a USB device to the host PC and is
therefore only applicable when the port operates in device role. Keeping
EUD enabled in other roles provides no benefit and unnecessarily keeps
the associated PHY resources enabled. Furthermore, enabling EUD in host
role can cause the USB controller to misbehave because the EUD hub
supports only a single upstream-facing port.

Address this by treating EUD as usable only in device role. The
role-switch callback enables or disables EUD as the port enters or
leaves device role. A sysfs enable request made outside device role is
recorded and honored when the port subsequently switches to device role.
Additionally, synchronize EUD state management across different paths to
avoid races and maintain consistent hardware state.

Reviewed-by: Peter Chen <peter.chen@kernel.org>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Tested-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Signed-off-by: Elson Serrao <elson.serrao@oss.qualcomm.com>
---
 drivers/usb/misc/qcom_eud.c | 70 ++++++++++++++++++++++++++++++++-----
 1 file changed, 62 insertions(+), 8 deletions(-)

diff --git a/drivers/usb/misc/qcom_eud.c b/drivers/usb/misc/qcom_eud.c
index 9566e5373b9b..2e2cf8b48464 100644
--- a/drivers/usb/misc/qcom_eud.c
+++ b/drivers/usb/misc/qcom_eud.c
@@ -16,6 +16,7 @@
 #include <linux/phy/phy.h>
 #include <linux/platform_device.h>
 #include <linux/slab.h>
+#include <linux/string_choices.h>
 #include <linux/sysfs.h>
 #include <linux/usb/role.h>
 #include <linux/firmware/qcom/qcom_scm.h>
@@ -58,6 +59,8 @@ struct eud_chip {
 	struct device			*dev;
 	void __iomem			*base;
 	struct eud_path			*paths[EUD_MAX_PORTS];
+	/* serializes EUD control operations */
+	struct mutex			state_lock;
 	phys_addr_t			mode_mgr;
 	phys_addr_t			tcsr_check;
 	unsigned int			int_status;
@@ -178,17 +181,33 @@ static ssize_t enable_store(struct device *dev,
 		const char *buf, size_t count)
 {
 	struct eud_chip *chip = dev_get_drvdata(dev);
+	struct eud_path *path;
 	bool enable;
 	int ret;
 
 	if (kstrtobool(buf, &enable))
 		return -EINVAL;
 
+	guard(mutex)(&chip->state_lock);
+
 	/* Skip operation if already in desired state */
 	if (chip->enabled == enable)
 		return count;
 
 	if (enable) {
+		path = chip->paths[chip->port_idx];
+
+		/*
+		 * If not yet in device role, honor the userspace request and defer
+		 * EUD enablement until the port transitions to device role in the
+		 * set_role callback.
+		 */
+		if (path->curr_role != USB_ROLE_DEVICE) {
+			dev_info(chip->dev, "Deferring EUD enable until port enters device mode\n");
+			chip->enabled = enable;
+			return count;
+		}
+
 		ret = enable_eud(chip);
 		if (ret) {
 			dev_err(chip->dev, "failed to enable eud\n");
@@ -226,6 +245,8 @@ static ssize_t port_store(struct device *dev, struct device_attribute *attr,
 	if (port < 0)
 		return port;
 
+	guard(mutex)(&chip->state_lock);
+
 	/* Check if the corresponding path is available */
 	if (!chip->paths[port])
 		return -EOPNOTSUPP;
@@ -307,14 +328,18 @@ static irqreturn_t handle_eud_irq_thread(int irq, void *data)
 	struct eud_path *path;
 	int ret;
 
+	guard(mutex)(&chip->state_lock);
+
 	path = chip->paths[chip->port_idx];
 
-	if (chip->usb_attached)
-		ret = usb_role_switch_set_role(path->controller_sw, USB_ROLE_DEVICE);
-	else
-		ret = usb_role_switch_set_role(path->controller_sw, USB_ROLE_HOST);
-	if (ret)
-		dev_err(chip->dev, "failed to set role switch\n");
+	if (chip->enabled && path->curr_role == USB_ROLE_DEVICE) {
+		if (chip->usb_attached)
+			ret = usb_role_switch_set_role(path->controller_sw, USB_ROLE_DEVICE);
+		else
+			ret = usb_role_switch_set_role(path->controller_sw, USB_ROLE_HOST);
+		if (ret)
+			dev_err(chip->dev, "failed to set role switch\n");
+	}
 
 	/* set and clear vbus_int_clr[0] to clear interrupt */
 	writel(BIT(0), chip->base + EUD_REG_VBUS_INT_CLR);
@@ -326,7 +351,30 @@ static irqreturn_t handle_eud_irq_thread(int irq, void *data)
 static int eud_role_switch_set(struct usb_role_switch *sw, enum usb_role role)
 {
 	struct eud_path *path = usb_role_switch_get_drvdata(sw);
-	int ret;
+	struct eud_chip *chip = path->chip;
+	int ret = 0;
+
+	guard(mutex)(&chip->state_lock);
+
+	/*
+	 * EUD is usable only in device role. Power it down for every other
+	 * role to avoid keeping an unusable module 'ON'. chip->enabled
+	 * preserves user's sysfs configuration and is not modified across
+	 * role transitions.
+	 */
+	if (chip->enabled && path->num == chip->port_idx && role != path->curr_role) {
+		if (role == USB_ROLE_DEVICE)
+			ret = enable_eud(chip);
+		else if (path->curr_role == USB_ROLE_DEVICE)
+			ret = disable_eud(chip);
+
+		if (ret) {
+			dev_err(chip->dev, "failed to %s EUD for role %s: %d\n",
+				str_enable_disable(role == USB_ROLE_DEVICE),
+				usb_role_string(role), ret);
+			return ret;
+		}
+	}
 
 	/* curr_role tracks the role from EUD's point of view */
 	path->curr_role = role;
@@ -489,6 +537,8 @@ static int eud_probe(struct platform_device *pdev)
 
 	chip->dev = &pdev->dev;
 
+	mutex_init(&chip->state_lock);
+
 	chip->base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(chip->base))
 		return PTR_ERR(chip->base);
@@ -539,8 +589,12 @@ static void eud_remove(struct platform_device *pdev)
 {
 	struct eud_chip *chip = platform_get_drvdata(pdev);
 
-	if (chip->enabled)
+	mutex_lock(&chip->state_lock);
+	if (chip->enabled) {
 		disable_eud(chip);
+		chip->enabled = false;
+	}
+	mutex_unlock(&chip->state_lock);
 
 	device_init_wakeup(&pdev->dev, false);
 	disable_irq_wake(chip->irq);
-- 
2.34.1

