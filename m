Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360323;
	b=WvrvVBDnv39SQezu7fzIyYeCRBXPyDmVKgY5M6xFzeBbkVZ4gJ6o/A8JHfeOGSEQn/cW
	 KJPociaQYX72vrfWpwBudu7SC4BeGHYReB+fsP+o35hDUDfrNzOLKzx2IxYb4+9zI+3RI
	 5n8n6SsxR6iVL0dr84YQyqHm1IDBCrUERf+opuI2+YjoDzFTQ02LzygZ16VPkZsaiGKZt
	 OGeRLKnd0WwYlCihvKEzoPhuqH6kihWNDYSOZpq+J94kf744vc25+058fZ6hUj9xagCwy
	 1yxaQTgeLNj4dDyBImkI9VfoSWADMe2/9G6D6zK+r73aGmq0y+IBKfA84CP2Dh9L3qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360323;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2i06P7p2zIhAJpCcbbfRBu4UMHG2emSpwp3/T723tXQ=;
	b=zJml02L6dERyQFo4oFqLzX+9M32AtwumjvPDGDAExGEhYefZYe58hKEnLk72NN+S0fSE
	 XvrZSoM3epWjEwWucwdYkDhSdwt+nWbD3+G+MT8lIKFgVIOr/q5eWsCjkrdWaNTMyTS54
	 X+RSLlfJFiXxR3xQsZNeN45tJxuFuCLxvtWlHeBTOywBm0vln9x9Fr904DZPkspxarhtB
	 ftMbVA25Y1cQPfTk3j5fpIovUJfYtS/WpxKE2rPjBtfYodxXHxbw2K3x8ttlksXUzhPTZ
	 ICmcRt7me6Sj69VWhfi3R7ZqMN3KuviyRnqzgjw7pNDPrcOdED1SrMQJoLhr6HvdZfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gAAEfrNK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YU4aLWEj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B0DF606A32D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:45:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B0DF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gAAEfrNK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YU4aLWEj
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwWwD4032072
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:45:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2i06P7p2zIhAJpCcbbfRBu4UMHG2emSpwp3/T723tXQ=; b=gAAEfrNK062l+nt8
	KJM9VUlrPT0JCmDf1P8rXWnV/8xPOsMKnGroXvNLyWcMWzCVqx66uQPSpQ4AQWUG
	mPQDG0gOwPq2qdeaiBB0az9Co1UVJIn6jIgeggeeX2XvmqcMqkv3FGm9Yxt60LAp
	ezjC86thd8AYS0vVaMkBST90ImfadDZZJGSXODkLBuWRsKHpcP2G4tt5RolanZEU
	6D6iFqggnmcJbbtYc0HQ1NYMfk73z5Q3QfyaJDX3SN+AK/tgE6oQRlTWMhqHqRPm
	8/IvKH1n9ldG//NAoN8BTJP0ASOJFfL0E8SdGYXMU3l4KTTnZ9ejOYTD6uUSy3hg
	ZbKakw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjabyre-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:45:21 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5602505b32aso10946011cf.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:45:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360321; x=1797965121; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2i06P7p2zIhAJpCcbbfRBu4UMHG2emSpwp3/T723tXQ=;
        b=YU4aLWEjsiaLtXtSyqrZvbWwUpo4KV34V3qiD3K3LDOnuah7fs6O1HiSAfbyFp94w6
         V6HhRRxD0tpYWlpAWUC6y0U26ovuAZ9SmV5FN9v3bo8W79STkBAv9L6m6ZKVHSH48t9b
         Z2gmJFlVJXm4NUtlWUFnWbHvVeMAx94kfelxVYMp/A2KTScRgnI1su6WmRb7xYNF2KSy
         ZHAZCXZQHXZ98+FZKqXh+rfw89/6f1JaIwtzqXieAlkcGQGFXG6QPeH0YUYMR0cbIYbh
         VBbLplZutqxSj107C9z/6FLBgUfp2SaDY6o3jnpB202DzntEr7Yi06XrcYDyXK7Gf+Uh
         He7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360321; x=1797965121;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2i06P7p2zIhAJpCcbbfRBu4UMHG2emSpwp3/T723tXQ=;
        b=sD1/EmPOh4JUpWQ1BO8zBjVebRUgBhPEUO0Kdpj0TlLRpgqdrwhlMrkV2MImrD/pAd
         wQDzYe/BCkBo0MF2/mOQ55/onUQjfW+PxiSM4o6msTl+vehaRHgLF+06PKIfAVvMdvsu
         YdjAuCxZ8qVyD04sqBJ1rDikbmbNdAQmiF0KL480jYWrFmA3SnYxvTSHk4egynNTnfuc
         pnpIF2Gv7zgNGDsm9AkLWr9QjaG+K7Ec9ouEwNs5dg0AuWzP+/kufoi5ZABfn5qobstP
         9STMF+9z/7G5bBUWwfMnuZfynSeNiif5M/gUcRWAc49SJJPOSUyBbBz1yDO2Se3rSeAh
         H8Qw==
X-Forwarded-Encrypted: i=1; AL+hErEhEF3JJpjSzIfPqSjEsVuHqPw1BVks76AQHNaAZbmeXQWQYC4ASAfQ1AdAENF2P9Rc7jdbO96g/TmRSpYU@vger.kernel.org
X-Gm-Message-State: AB4q+uH9kIuM60G/mNEnBAL+iwRdA9OGQ+ybiyh+g4JN5oQYTrsZ+k5t
	8Mpsx3BRR3GhuQ+1CVjLw5U4qRarQHNSfRnJH6+HtcNI4fqbQyx+gHnNu1qNHsm0aCo651WcdX6
	psKurFI62/Sd7PMWoBttZNs7WXKvksQB+VquyTadTwpC2JSzGCH47pfLEJ11jC3pjJqMC
X-Gm-Gg: AZFdTZcEhZDNtFtkQrLrk5fkbNzZNGqj3mVeH3N/OpOYVelUAzj+FR6UcxuWGKJaLnQ
	aMGDjs/CDIyawZVINJrIeaxYDdp6EIp5MNFQxPHPIiomezJIRpQgNfJlLU6JVzygA9Q7SNO0LbY
	nDCHwz5hVOb7NMoNybC8RS3K0Wmurdaj5rsoG6FitwLe87h80Bg+n7IMlZ7czsOUptsB5ExLk/a
	ag9htG9za/JWtaeft8/S5u7z+FJV0oKXsKriJSi6aLVvxMbRnocuGNVkjmjnmVZK2Ewnlgr7lKY
	dOa/phr44+iRYsIu5lURO06Kc+tFhNcRVliXLpMjTkqgxNytYgojJIaNHLPVRkOMr2SbURxbaxP
	gyEUHMgtV8yrkw6j/Vhbe4QhyE+YEDAOCoNmUynpHn6Ocgmgm1K+7gHTQfYthRyie3MoH/L0K/l
	4rukGeoyZhrcfKlmwVm31wj0EfqagvQretvROtdVRzFHsFRW63sdBfCtV/N8eVprjtICSvrLyX
X-Received: by 2002:ac8:7646:0:b0:55e:ae4d:2a1a with SMTP id d75a77b69052e-5603dd31e56mr3925531cf.74.1797360320724;
        Tue, 15 Dec 2026 10:45:20 -0800 (PST)
X-Received: by 2002:ac8:7646:0:b0:55e:ae4d:2a1a with SMTP id d75a77b69052e-5603dd31e56mr3924721cf.74.1797360320069;
        Tue, 15 Dec 2026 10:45:20 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043d4e3sm654761e87.75.2026.12.15.10.45.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:45:17 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:45:06 +0200
Subject: [PATCH v2 3/4] usb: chipidea: msm: keep the glue device from
 runtime-suspending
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
Message-Id: <20261215-msm8974-hsic-chipidea-v2-3-0e15b4f3ce6c@oss.qualcomm.com>
References: <20261215-msm8974-hsic-chipidea-v2-0-0e15b4f3ce6c@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-hsic-chipidea-v2-0-0e15b4f3ce6c@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Xu Yang <xu.yang_2@nxp.com>,
        Peng Fan <peng.fan@nxp.com>, Peter Chen <peter.chen@kernel.org>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2284;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=SNVuM6IyzK8OFMsGC4Ms9HLyt+elVzuJAJuIZd+Xhi8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIYq2h6dMOdvg89Y9cY89gJ9fJGLem+LgxUd77
 QSJEma2HWiJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayGKtgAKCRCLPIo+Aiko
 1cavB/94jhCpLCdazIoAqDZkPn5NIBydfXprqtPbO7m6M1E35rG/R+jr2P4U+QvjJ2g8nuGkBwb
 7+LOZbigDIyd1FdDygdg+HQ/AUy5ShY/SglNhYOQYnQ3S1VatepmcWsQhuO/qGC8pxhFHSg0p3H
 zc+xDtf/Ooc8h/+mDJBvCLBkNzm/9dhZRwkVc1Z9cVTsOamPwCf2O+pnquxD/SYupd9xCw3/YXE
 o2hCFdv8iPnFDpFxZJaO0hEIzgs6eC+65cTtWglEY9MeHR4FqGuALKDvVxj4sIQRwFLa0jAWvY+
 zJsB708bi9AI31u8/h2Kn8r+AHu5XL0pTSbSMzpXLoKHk8wk
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX5faTWEEwhNvf
 vegMkDwyGof9rrI0xzdP7SijgCoFUpRFEq3oSNCmU/vwO+80OmgRilHIT4PMiDyPMWdXfMAPnZ+
 6MM7lbOi/6oTy9nivxmrKDQ8dPdD+90=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b218ac2 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=aEFnoTTZfSHi3EjCAAcA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: OOGrIJTGJLmKyD7Z-LKSkSd9XV7pZHVx
X-Proofpoint-GUID: OOGrIJTGJLmKyD7Z-LKSkSd9XV7pZHVx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfXxzccIE+dGgyo
 4qDarqoQoK7QuNlQ6/foAIjMyiL9ffAewa2bneiCZcyvgIOA4f3PRLB0mlqRv8V7zdalt6YAp1Z
 uAKCGV2oxFwcRYbIFHDR11vfldybec4Cum7Sv8OXs0d9GPYnmG19AI8wRQ3bGcSqkgAS+QfC2cJ
 mchcrKWes1IKcyq/7/6+JGc8Sp48oGHPPoqvqE/HvWY4OgMY/b0R6vK4SOL5HZZnOR4xkPqM48x
 zSiYSQpqXDjMs3l5xAkKQ1K0PDml6pyiu145aC1xsoUC4KMNp+ybOChUx2f830b7UDYaQLmFjfD
 SPDaMaHBNJXwXGhwQnsWiCjv8IPIlLLMwTSNZlO6VJbMAZPlcwjWelOC76zGnWKs7jfP+ap/EIK
 BWB0Swm1NaQRElfZ5RpCxKTk6P1T3SB+JbQRYJbqwXEEQpLxjlDsHVI3xb9v5VkglK71TCMgXia
 +669WRKVHJ1ugsiZiAQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150074

The msm chipidea glue enables runtime PM with pm_runtime_no_callbacks()
and nothing holding a usage count. The ci core child does not enable
runtime PM, as the glue does not set CI_HDRC_SUPPORTS_RUNTIME_PM, so it
never keeps its parent resumed either. Right after a successful probe
the driver core's pm_request_idle() runtime-suspends the glue, and when
the glue sits in a power domain - the HSIC instances live in the
USB_HS_HSIC GDSC on msm8974 - genpd then powers the domain off
underneath the running controller. The EHCI register file reads back
zeroes, an onboard hub's connect is never seen, and subsequent bus
accesses into the unpowered block wedge the interconnect, eventually
taking the whole SoC down.

Take a runtime PM usage count on the glue for the lifetime of the
controller, so that the domain stays powered.

Implementing runtime PM for the controller (CI_HDRC_SUPPORTS_RUNTIME_PM)
would let the domain be turned off while the bus is idle, but it
requires low power handling for the PHYs, the HSIC asynchronous wakeup
interrupt and restoring the controller state after the domain is powered
off, none of which the glue supports. Keep the domain powered for now
and leave runtime PM to be implemented separately.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/usb/chipidea/ci_hdrc_msm.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/usb/chipidea/ci_hdrc_msm.c b/drivers/usb/chipidea/ci_hdrc_msm.c
index cec8474d7a95..f7a8005ed39d 100644
--- a/drivers/usb/chipidea/ci_hdrc_msm.c
+++ b/drivers/usb/chipidea/ci_hdrc_msm.c
@@ -262,6 +262,7 @@ static int ci_hdrc_msm_probe(struct platform_device *pdev)
 	ci->ci = plat_ci;
 
 	pm_runtime_set_active(&pdev->dev);
+	pm_runtime_get_noresume(&pdev->dev);
 	pm_runtime_no_callbacks(&pdev->dev);
 	pm_runtime_enable(&pdev->dev);
 
@@ -279,6 +280,7 @@ static void ci_hdrc_msm_remove(struct platform_device *pdev)
 	struct ci_hdrc_msm *ci = platform_get_drvdata(pdev);
 
 	pm_runtime_disable(&pdev->dev);
+	pm_runtime_put_noidle(&pdev->dev);
 	ci_hdrc_remove_device(ci->ci);
 	clk_disable_unprepare(ci->iface_clk);
 	clk_disable_unprepare(ci->core_clk);

-- 
2.47.3

