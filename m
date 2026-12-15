Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797307537;
	b=Y84kowMrxY/WQ9F23SMseBf0MooB+8zpvApCA+HlAPSfUtF8T0AcNg9tOONRo8FSqOl5
	 rTRy+49/qN8ilyMCzT9LUIGd8m3ykBQM6olBJsMUBV9PsvP5SqQT0BBAsmppdvF7tIA9i
	 cgUoyOwOmbB6asnkInIRdIxBHbGzCfSGzkiRuuJ50Hi0lcurwFCzb0qhrqPS6Rr78/7RX
	 VzTKFuSR9HVHqbwaH4eo6TCznP0TRild+6QPlx4Z2WTVdHXVik2KoCblW9zYLuLEiwHh2
	 YrC6TGyiR2kxuagU48O98yNWuEN/BM4ptzU7BqB7mponEf+Q48IwDhxEG96YbCi3KnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797307537;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KSka9gfzloziQHj1EfSCJ3lCK5cFrQoHMYrco72lTv8=;
	b=FOq9p+8jh1JLMg4On8no262lsFJkVjafuPGlKFNjbd6WjbxWpt+s8Wy8zW5RoeJmO3XR
	 NreJKeOekrfG1XgB8emuuVCHqDQofCjvD/7AGg/0EdgNGbJwgcOQrgt7JtAWyW2U02zqm
	 oEdUfZhq5QqwLTCliS+XOOQhsyvblbO5NZ8jPyBmNOFLwNuHwiynLK752qLjHgNRTDntz
	 yR8S6NxO7sz6lGZ4tztwX62/AoABDbU7WOCRUuBHrQy6LLJvjG2RjavbAlxPhK6Un1zu8
	 O+xtCwl4VuRjRL8uoceGwqWoQR9eX5M/X9F/WTBopTW+0CEj62k7XxHombS72oIs0+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pa5Z1IxD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kbrEJJmU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D0FC606A699
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 04:05:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D0FC606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pa5Z1IxD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kbrEJJmU
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GoPX726525
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 04:05:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=KSka9gfzloziQHj1EfSCJ3lCK5cFrQoHMYr
	co72lTv8=; b=Pa5Z1IxDbA9evDSqi23DCqRMPUw68AtmLKY+HUifKazOEpRIltB
	GpD+fdxqIt1HWVG1ubLBmTSVNKk5p6TkFKtpCpnc7B2cFQNXrDUITxhpBEsdW1iv
	bTSvXQSayq1TmhIeHOqeIsXiLaefEgdwmMkSwayjwVK7hyl4R7iZF3oKvSluickw
	pDNeZh6BEWWUTqOUWkmVG1wTouoGACbQCSZr7XvHKbpalxRrCHzWnEIarKPaGaQD
	gUeZdYZoWmHIrlQS1/zWNtNPdsrT0YPypJOUL0fRV26/sVShODlYl6Q2yB+7HIvE
	oEq5YC8N96psJi1S9QYvC9exNOqg904qYGg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhrp9r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 04:05:35 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so370168eec.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 20:05:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797307534; x=1797912334; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KSka9gfzloziQHj1EfSCJ3lCK5cFrQoHMYrco72lTv8=;
        b=kbrEJJmUdUwU5NIzHLhGAI/kJjZ0lqYnRrTcTjPbwVYdearAUm5/QFGrpLupP6D4gA
         6ZJGpEhICgafm6+Oh5tu/rwyuLn/sP1WhcW39HKSD4qvdTz7/VUMqiejZ+tBIyOGGq8s
         3CjbAy/8qJP5rPw9Fg2bIF3rqtIcsLQ6x/5oaKuSX+O3U2xdG6qwJ8tKbF3SjVWf6VDl
         LoBwhImtFrR06lxJukljPgS7Rt+BYoE/KWrJuZxQie9s9X5EgKVy2LE1kNDK7BSDobpO
         2QWN+iJShbD/Y1stkq791Q4+eRgN9cw5sVGq7GoQqrpbBkFST+8PgDzHrls5htR/GJnO
         xzhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797307534; x=1797912334;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KSka9gfzloziQHj1EfSCJ3lCK5cFrQoHMYrco72lTv8=;
        b=zkZN9rTO8iKuJg3w+fg1OYkhYTZfaxRuKF3+SIWoyZ2Apq7pKhXUCiOwJ9iMzfgUcD
         DMTw2L8WP9lY2vBjKgOwW4rUOdBXf8D10njpyHfJpyZqVfKEEULPjbuwIMt3RQDGFXMN
         kDOUFX6KHma+Tn833FfajYEZ/Zt7GlGxUrBr11v+j4PzJAsVi3CQwOcDicvZaUK22aGH
         zDIhseNDos+hf/Plj+3IvO+S+co2gwJygKOb4SsDBvDKNr7VH/lryDo6RIIJsQgJhrNe
         mo1/WXcv7G3iSG3G6/Ye+86DQH1W54zbde5pCUJVjIRdUkQqutQh+g8TJPf+IUaZ9UPU
         p6lg==
X-Forwarded-Encrypted: i=1; AL+hErG0klt2IA9PsJnekcBe7OnDR/PO37kL0NmaPB+SzNfIpInNL+f5UL6pbLMf8PmDph79TdtQutmp5Iq2PSUW@vger.kernel.org
X-Gm-Message-State: AB4q+uFuiU2yZKWC8ANyN+er7MwY1Nk7QHAOelPx+uFZqwXYnfx0IWhX
	68j0K9K3et5FC1FwCoh9onLCjk8OZ57To75naLps18lmlizo6nBq7Dup+kpTbNZE+aucd6xRcAS
	OBJiuUiNeFITY7fuwhR1vtk9fzyd356qfRQ2JLL7IHjw/tvPeZS0OwAJKQneBrWP67XhV
X-Gm-Gg: AZFdTZdyfwWEdGy5AyOmeRYN5/nOZZ4Jpr5/3I1sODSh1/Dc6Tyhmq0/5CGft4VNEEp
	pRZkR1qD0jIjG0yTcjzFGki1EZYz4wBZSpe6HjxV3YwkDA/X5fABNtyq66lvJKiypecA/YyKDzy
	K/gV2gQVk/5p1FtF+35ASGYp5T8cD5awpJJREU5gN5/sjP4kAloJS1Q9jLLkhMBfinfhGbqI8m6
	NxBNesXf7WDxTtLR47uBetgZTPBaesqnAYsyVgKdPeqwBi6ggyMkIk5KPBmn2MlCYHuVLC/jMYG
	RzVzJmB4o0MVUsClmp/POKhRZKQ2xWwcToWC5pUW7vfx83EloVax3h755eIxKHFcGU06dZycX1T
	tURgY3tVZy5GCbS5uFQx9TcoZyN9OpR4NLq0i8VMSZMuruMUlPkamNWuCtmSV+POfri1I8os2+V
	7nxp+IofYnDiWBphg2MUc1UPpxqV4OAF9mWaO9Wy57jmY=
X-Received: by 2002:a05:7301:9c95:b0:386:a3fe:44de with SMTP id 5a478bee46e88-389fc963a0bmr8760195eec.28.1797307534022;
        Mon, 14 Dec 2026 20:05:34 -0800 (PST)
X-Received: by 2002:a05:7301:9c95:b0:386:a3fe:44de with SMTP id 5a478bee46e88-389fc963a0bmr8760158eec.28.1797307533411;
        Mon, 14 Dec 2026 20:05:33 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3cf81sm1588710eec.20.2026.12.14.20.05.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 20:05:33 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH] arm64: defconfig: Enable Intel I225/I226 Ethernet driver
Date: Tue, 15 Dec 2026 12:05:26 +0800
Message-ID: <20261215040526.176846-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAxNSBTYWx0ZWRfX0P3EY0/V9FVI
 1mRmurwvVuCgN41YIbD/PDAcqWkNtW/WOzzCa4QOKhcLB7kW3WujUO4sCOn1YVhISi6ojP5frxP
 Y/11aPpBzko37e/+ozbuyhfJDFrxgTB0+4WD8E1Ef7K0thjudKY7A2QWfb00nE7HyvtRxIkcsL6
 VKFrE3Jw9qqp0sb1GVnnx9kmGRuw0DoFmUh5LH3ZjMCX5tj4hc9ARmPVNODsiafxEaqBTE4D7Jo
 8kO/EzaXLw5Z26i8HOBqjEoLsr1VXfdzdVCvyUoGUA/ZH/3iSZ/q2ztySfXP6FOgNkAmFWi9FYZ
 dDkI9XIw5Nao5Gruy4maygZokJTswxW+ooxmL9dRC9tbsVqrXVbVFjeGl07+cyaMzBejyhbVbql
 1SlAz0lhXTJg6UXRQb2Qqbf2FniFBpFKguP4+DNfILD46Ydsp92AAbaGSiUWsY23ww6AGWpCviU
 Gm33+0Plodu8tK+Sb9Q==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b20bc8f cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=TKyGCkN3Lb8AbB-rrlwA:9 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: __IKlm0QIK8gbAjd1b2DO-4-l7Q25xFz
X-Proofpoint-GUID: __IKlm0QIK8gbAjd1b2DO-4-l7Q25xFz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAxNSBTYWx0ZWRfXy3s8FocqUgEb
 pP0ERtYZqMpxoexK2HlQA0kLqau/99p0ikuy6Dq12VR40E6Kvoe5PsOKXPH4Y97R0Nk2cAugf6E
 ykNvMeOyl5omzuVgqfqoWsLZZVBqkfI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150015

The Qualcomm Nord RRD board has four Intel I226-IT Ethernet controllers
sitting behind an ASMedia ASM2806I PCIe switch. Enable the igc driver
as a module to support them.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index b1d57aa26cff..60df8b03b41b 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -405,6 +405,7 @@ CONFIG_E1000=m
 CONFIG_E1000E=m
 CONFIG_IGB=m
 CONFIG_IGBVF=m
+CONFIG_IGC=m
 # CONFIG_NET_VENDOR_ADI is not set
 # CONFIG_NET_VENDOR_LITEX is not set
 CONFIG_MVNETA=m
-- 
2.43.0

